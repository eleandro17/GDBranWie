-- Estado genérico: una sala = una entrada de datos/salas.lua
-- Fuente de la sala: un mapa de Tiled (s.mapa) o una sala generada (sin mapa).
EstadoSala = Class{__includes = Estado}

ajustes = ajustes or { hud = true }   -- se define en main.lua; esto evita errores si falta

local function indiceSala(id)
    for i, s in ipairs(SALAS) do
        if s.id == id then return i end
    end
end

-- ================= CARGA =================
function EstadoSala:ingresar(parametros)
    parametros = parametros or {}
    if parametros.sala then                 -- sala suelta (por ejemplo, la ayuda)
        self.idx, self.sala = 0, parametros.sala
    else
        self.idx = assert(indiceSala(parametros.id), "Sala inexistente: " .. tostring(parametros.id))
        self.sala = SALAS[self.idx]
    end

    self.mundo = BUMP.newWorld(8)
    self.panel = FichaLarga()
    self.camara = CAM()
    self.fichas, self.puertas, self.spawns, self.rectParedes = {}, {}, {}, {}
    self.objetos, self.disparadores, self.personajes = {}, {}, {}
    self.dialogo = nil
    self.cerca, self.cercaNpc, self.aviso, self.tiempoAviso = nil, nil, "", 0

    local entidades = self:CargarMapa()
    for _, e in ipairs(entidades) do
        if e.tipo == "ficha" then
            table.insert(self.fichas, Ficha(e.x, e.y, e.contenido, e.sprite))
        elseif e.tipo == "puerta" then
            table.insert(self.puertas, { x = e.x, y = e.y, w = e.w or 8, h = e.h or 8, destino = e.destino })
        elseif e.tipo == "spawn" then
            table.insert(self.spawns, e)
        elseif e.tipo == "objeto" and e.item then
            local clave = self.sala.id .. ":" .. e.item
            if not inventario.recogidos[clave] then
                table.insert(self.objetos, Objeto(e.x, e.y, e.item, e.sprite, clave))
            end
        elseif e.tipo == "disparador" then
            table.insert(self.disparadores, { x = e.x, y = e.y, w = e.w or 8, h = e.h or 8,
                                              texto = e.texto, usado = false })
        elseif e.tipo == "npc" then
            e.clave = self.sala.id .. ":" .. (e.nombre or "npc")
            table.insert(self.personajes, Personaje(e.x, e.y, e))
        end
    end

    -- spawn: el que corresponde a la sala de la que venimos, o el primero
    local sp = self.spawns[1] or { x = 28, y = 68 }
    for _, e in ipairs(self.spawns) do
        if e.desde and e.desde == parametros.desde then sp = e end
    end
    self.jugador = Jugador(sp.x, sp.y, self.mundo)
    self.tiempoEntrada = 0.5                          -- ignora la tecla mantenida al entrar
    self.enPuerta = self:PuertaBajoJugador() ~= nil   -- apareció sobre una puerta

    musica.poner(self.sala.musica, self.sala.volumen)
    -- la animacao de branwie 3D
    self.anim = self.sala.animacion and Animacion(self.sala.animacion) or nil

    if parametros.aviso then self:Avisar(parametros.aviso, 4) end
end

local function agregarPared(self, x, y, w, h)
    local o = { esPared = true }
    self.mundo:add(o, x, y, w, h)
    table.insert(self.rectParedes, { x, y, w, h })
end

-- Devuelve la lista normalizada de entidades {tipo, x, y, w, h, contenido, destino, desde, sprite, item}
function EstadoSala:CargarMapa()
    local s = self.sala

    if s.mapa and existe(s.mapa) then
        self.mapa = STI(s.mapa)
        self.anchoPx = self.mapa.width * self.mapa.tilewidth
        self.altoPx = self.mapa.height * self.mapa.tileheight

        local lista = {}
        for _, capa in ipairs(self.mapa.layers) do
            if capa.type == "objectgroup" then
                for _, o in ipairs(capa.objects) do
                    if capa.name == "paredes" then
                        agregarPared(self, o.x, o.y, o.width, o.height)
                    else
                        local p = o.properties or {}
                        local tipo = o.type
                        if not tipo or tipo == "" then tipo = o.class end
                        if not tipo or tipo == "" then tipo = capa.name end  -- la capa dice qué es

                        local x, y = o.x, o.y   -- la puerta usa su esquina
                        if tipo ~= "puerta" then  -- spawn, ficha, objeto y npc: centro del tile
                            local cx = o.x + (o.width or 0) / 2
                            local cy = o.y + (o.height or 0) / 2
                            x, y = math.floor(cx / 8) * 8 + 4, math.floor(cy / 8) * 8 + 4
                        end

                        local nombre = (o.name ~= "") and o.name or nil
                        local contenido = p.contenido or nombre
                        if tipo == "objeto" and nombre and CONTENIDO[nombre] then
                            tipo, contenido = "ficha", nombre   -- un Name que existe en contenido.lua es una ficha
                        end

                        local entrada = { tipo = tipo, x = x, y = y,
                            w = (o.width and o.width > 0) and o.width or 8,
                            h = (o.height and o.height > 0) and o.height or 8,
                            contenido = contenido, destino = p.destino,
                            desde = p.desde, sprite = p.sprite, item = p.item or nombre }
                        if tipo == "npc" and nombre and NPCS[nombre] then
                            for k, v in pairs(NPCS[nombre]) do entrada[k] = v end   -- sprite, líneas, entrega...
                            entrada.nombre = nombre
                        end
                        table.insert(lista, entrada)
                    end
                end
            end
        end

        -- si el mapa trae sus propias fichas o NPC, se ignoran los de salas.lua (así no se duplican)
        local enMapa = {}
        for _, e in ipairs(lista) do enMapa[e.tipo] = true end
        for _, e in ipairs(s.entidades or {}) do
            local duplicado = enMapa[e.tipo] and (e.tipo == "ficha" or e.tipo == "npc")
            if not duplicado then table.insert(lista, e) end
        end
        return lista
    end

    -- Sala generada: borde de paredes + paredes extra opcionales
    self.mapa = nil
    local T = 8
    self.anchoPx, self.altoPx = (s.tilesAncho or 30) * T, (s.tilesAlto or 17) * T
    agregarPared(self, 0, 0, self.anchoPx, T)
    agregarPared(self, 0, self.altoPx - T, self.anchoPx, T)
    agregarPared(self, 0, 0, T, self.altoPx)
    agregarPared(self, self.anchoPx - T, 0, T, self.altoPx)
    for _, r in ipairs(s.paredes or {}) do agregarPared(self, r[1], r[2], r[3], r[4]) end
    return s.entidades or {}
end
-- ================= AVISOS Y DIALOGOS =================
function EstadoSala:Avisar(texto, segundos)
    self.aviso, self.tiempoAviso = texto, segundos or 2
end

-- texto: una frase o una lista de frases. alTerminar: función opcional que se ejecuta al cerrar el diálogo.
function EstadoSala:AbrirDialogo(texto, alTerminar)
    self.dialogo = { lineas = (type(texto) == "table") and texto or { texto }, i = 1, alTerminar = alTerminar }
end

-- Hablar con un NPC; si tiene un objeto para entregar, lo da al terminar (una sola vez)
function EstadoSala:Hablar(p)
    if p.entrega and inventario.recogidos[p.clave] then
        self:AbrirDialogo(p.despues or p.lineas)
        return
    end
    self:AbrirDialogo(p.lineas, function()
        if p.entrega then
            inventario.agregar(p.entrega, p.clave)
            local receta = inventario.combinar()
            self:Avisar(receta and receta.mensaje or (p.nombre .. " te dio: " .. inventario.nombre(p.entrega)), 4)
        end
    end)
end

-- ================= ACTUALIZACION =================
function EstadoSala:actualizar(dt)

    if self.anim then self.anim:Actualizar(dt) end

    self.tiempoEntrada = math.max(0, self.tiempoEntrada - dt)
    self.tiempoAviso = math.max(0, self.tiempoAviso - dt)

    -- disparadores: al pisarlos se abre el diálogo (una vez por visita a la sala)
    if not self.dialogo then
        local j = self.jugador
        for _, d in ipairs(self.disparadores) do
            if not d.usado and j.posX >= d.x and j.posX <= d.x + d.w
               and j.posY >= d.y and j.posY <= d.y + d.h then
                d.usado = true
                self:AbrirDialogo(d.texto)
            end
        end
    end
    self.jugador.puedeMoverse = not (self.panel.abierta or self.dialogo)

    self.cerca, self.cercaNpc = nil, nil
    for _, f in ipairs(self.fichas) do
        f:Actualizar(dt)
        if f:Cerca(self.jugador) then self.cerca = f end
    end
    for _, p in ipairs(self.personajes) do
        p:Actualizar(dt)
        if p:Cerca(self.jugador) then self.cercaNpc = p end
    end

    -- objetos del puzzle: al pisarlos pasan al inventario
    for i = #self.objetos, 1, -1 do
        local o = self.objetos[i]
        o:Actualizar(dt)
        if o:Tocado(self.jugador) then
            table.remove(self.objetos, i)
            inventario.agregar(o.item, o.clave)
            if sonar then sonar("assets/item.ogg") end
            local receta = inventario.combinar()
            if receta then self:Avisar(receta.mensaje, 5)
            else self:Avisar("Encontraste: " .. inventario.nombre(o.item), 2.5) end
        end
    end

    self.camara:lookAt(self.jugador.posX, self.jugador.posY)
    clampCamara(self.camara, self.anchoPx, self.altoPx, ventana.ancho, ventana.alto)
end

function EstadoSala:PuertaBajoJugador()
    local j = self.jugador
    for _, p in ipairs(self.puertas) do
        if j.posX >= p.x and j.posX <= p.x + p.w and j.posY >= p.y and j.posY <= p.y + p.h then
            return p
        end
    end
end

function EstadoSala:ChequearPuertas()
    local p = self:PuertaBajoJugador()
    if not p then self.enPuerta = false return end
    if self.enPuerta then return end   -- empezó sobre una puerta: no cuenta hasta que salga de ella

    local final = self.sala.final
    if final then
        self.enPuerta = true   -- no se repite hasta que salga de la puerta
        if inventario.tiene(final.requiere) then
            self.irA = final.luego
            self.panel:Abrir(final.contenido)
        else
            MaqEstadoGlobal:cambiar("sala", { id = SALAS[1].id, aviso = final.falta })
        end
        return
    end

    if self.sala.creditos then
        MaqEstadoGlobal:cambiar("creditos")
        return
    end

    local destino = self.sala.siguiente or p.destino
    if destino == self.sala.id then
        self:Avisar("(la puerta apunta a esta sala)", 3)
    elseif indiceSala(destino) then
        MaqEstadoGlobal:cambiar("sala", { id = destino, desde = self.sala.id })
    else
        self:Avisar("(sala en construccion)", 2)
    end
end

-- ================= RENDERIZADO =================
function EstadoSala:DibujarFondo()
    love.graphics.setColor(0.16, 0.14, 0.2)
    love.graphics.rectangle("fill", 0, 0, self.anchoPx, self.altoPx)
    love.graphics.setColor(0.35, 0.3, 0.45)
    for _, r in ipairs(self.rectParedes) do love.graphics.rectangle("fill", r[1], r[2], r[3], r[4]) end
    love.graphics.setColor(1, 1, 1)
end

function EstadoSala:dibujar()
    love.graphics.setCanvas(lienzo)
    love.graphics.clear(0.1, 0.09, 0.14)

    self.camara:attach(0, 0, ventana.ancho, ventana.alto)
    if self.mapa then
        for _, capa in ipairs(self.mapa.layers) do
            if capa.type == "tilelayer" then self.mapa:drawLayer(capa) end
        end
    else
        self:DibujarFondo()
    end

    if self.anim then self.anim:Dibujar(self.anchoPx, self.altoPx) end
    love.graphics.setColor(1, 1, 1)
    for _, o in ipairs(self.objetos) do o:Dibujar() end
    for _, f in ipairs(self.fichas) do f:Dibujar(f == self.cerca) end
    for _, p in ipairs(self.personajes) do p:Dibujar(p == self.cercaNpc) end
    self.jugador:Dibujar()
    self.camara:detach()

    -- HUD (se apaga y se prende con H)
    love.graphics.setFont(fuentes.get(8))
    local altoBarra = 0
    if ajustes.hud then
        -- barra superior: dónde estoy
        love.graphics.setColor(0, 0, 0, 0.6)
        love.graphics.rectangle("fill", 0, 0, ventana.ancho, 12)
        love.graphics.setColor(1, 1, 1)
        local titulo = (self.idx > 0) and string.format("%d/%d  %s", self.idx, #SALAS, self.sala.titulo) or self.sala.titulo
        love.graphics.print(titulo, 4, 2)

        -- barra inferior: objetos que llevo (ícono assets/item_<id>.png; si no existe, el nombre)
        altoBarra = 12
        if #inventario.items > 0 then
            altoBarra = 20
            love.graphics.setColor(0, 0, 0, 0.6)
            love.graphics.rectangle("fill", 0, ventana.alto - altoBarra, ventana.ancho, altoBarra)
            local x = 4
            for _, id in ipairs(inventario.items) do
                local img = cargarImagen("assets/item_" .. id .. ".png", "nearest")
                if img then
                    local esc = math.min(1, 16 / img:getHeight())   -- como máximo 16 px de alto
                    love.graphics.setColor(1, 1, 1)
                    love.graphics.draw(img, x, ventana.alto - altoBarra + (altoBarra - img:getHeight() * esc) / 2, 0, esc, esc)
                    x = x + img:getWidth() * esc + 3
                else
                    local nombre = inventario.nombre(id)
                    love.graphics.setColor(paleta[15])
                    love.graphics.print(nombre, x, ventana.alto - 14)
                    x = x + fuentes.get(8):getWidth(nombre) + 6
                end
            end
            if inventario.puedeTransformar() then
                love.graphics.setColor(paleta[7])
                love.graphics.printf("[T]", 0, ventana.alto - 14, ventana.ancho - 4, "right")
            end
            love.graphics.setColor(1, 1, 1)
        end
    end

    -- aviso
    if self.tiempoAviso > 0 then
        local y = ventana.alto - altoBarra - 24
        love.graphics.setColor(0, 0, 0, 0.8)
        love.graphics.rectangle("fill", 4, y, ventana.ancho - 8, 22)
        love.graphics.setColor(1, 1, 1)
        love.graphics.rectangle("line", 4, y, ventana.ancho - 8, 22)
        love.graphics.printf(self.aviso, 8, y + 3, ventana.ancho - 16, "center")
    end

    -- ayuda de controles (mientras se mantiene apretada la C)
    if love.keyboard.isDown("c") then self:DibujarControles() end

    -- diálogo
    if self.dialogo then
        local y = ventana.alto - 44
        love.graphics.setColor(0, 0, 0, 0.9)
        love.graphics.rectangle("fill", 4, y, ventana.ancho - 8, 40)
        love.graphics.setColor(1, 1, 1)
        love.graphics.rectangle("line", 4, y, ventana.ancho - 8, 40)
        love.graphics.printf(self.dialogo.lineas[self.dialogo.i], 10, y + 5, ventana.ancho - 20, "left")
    end

    love.graphics.setCanvas()
    love.graphics.draw(lienzo, 0, 0, 0, ventana.escala, ventana.escala)
    self.panel:Dibujar(ventana)
end

function EstadoSala:DibujarControles()
    local img = cargarImagen("assets/controles.png", "nearest")
    if img then
        love.graphics.setColor(1, 1, 1)
        love.graphics.draw(img, math.floor((ventana.ancho - img:getWidth()) / 2),
                                math.floor((ventana.alto - img:getHeight()) / 2))
        return
    end
    -- sin imagen: lista provisoria
    local lineas = { "FLECHAS  caminar", "ESPACIO  leer / hablar", "T        transformar", "H        HUD", "ESC      menu" }
    love.graphics.setColor(0, 0, 0, 0.9)
    love.graphics.rectangle("fill", 20, 18, 200, #lineas * 10 + 12)
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("line", 20, 18, 200, #lineas * 10 + 12)
    love.graphics.setFont(fuentes.get(8))
    for i, l in ipairs(lineas) do love.graphics.print(l, 28, 24 + (i - 1) * 10) end
end

-- ================= INPUT =================
function EstadoSala:inputsJuego(key, repetida)

    if self.dialogo then
        if key == "escape" then
            self.dialogo = nil
        elseif not repetida and (key == "space" or key == "return") then
            self.dialogo.i = self.dialogo.i + 1
            if self.dialogo.i > #self.dialogo.lineas then
                local fin = self.dialogo.alTerminar
                self.dialogo = nil
                if fin then fin() end
            end
        end
        return
    end
        if self.panel.abierta then
        if not repetida then
            self.panel:Input(key)
            if not self.panel.abierta and self.irA then
                MaqEstadoGlobal:cambiar("sala", { id = self.irA, desde = self.sala.id })
            end
        end
        return
    end

    if key == "escape" then
        MaqEstadoGlobal:cambiar("menu")
        return
    end

    if key == "space" then
        if not repetida then
            if self.cercaNpc then self:Hablar(self.cercaNpc)
            elseif self.cerca then self.panel:Abrir(self.cerca.contenido) end
        end
        return
    end

    -- T: transformar (cambio de sentido) los objetos que lo permitan
    if key == "t" then
        if not repetida then
            local hechos = inventario.transformar()
            if #hechos > 0 then
                local nombres = {}
                for _, h in ipairs(hechos) do table.insert(nombres, inventario.nombre(h.a)) end
                local receta = inventario.combinar()
                self:Avisar(receta and receta.mensaje or ("Cambio de sentido: " .. table.concat(nombres, ", ")), 5)
            end
        end
        return
    end

    -- H: apagar / prender el HUD
    if key == "h" then
        if not repetida then ajustes.hud = not ajustes.hud end
        return
    end

    if repetida and self.tiempoEntrada > 0 then return end
    local dx, dy = 0, 0
    if key == "left" then dx = -1
    elseif key == "right" then dx = 1
    elseif key == "up" then dy = -1
    elseif key == "down" then dy = 1 end

    if dx ~= 0 or dy ~= 0 then
        self.jugador:Mover(dx, dy)
        self:ChequearPuertas()
    end
end