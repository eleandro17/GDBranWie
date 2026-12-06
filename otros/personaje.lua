-- NPC: ESPACIO estando cerca abre su diálogo. Al terminarlo puede entregar un objeto (una sola vez).
-- cfg: { nombre, lineas = {...}, despues = {...}, entrega = "id", clave = "...",
--        y UNA de estas tres formas de dibujarlo:
--        sprite = "assets/x.png"                                  imagen fija
--        sprite = "assets/x.png", tira = { frames = 2, fps = 2 }  tira horizontal de cuadros en un solo PNG
--        animacion = { patron = "assets/x%d.png", frames = 6, fps = 6, desde = 1 }   cuadros en archivos sueltos }
Personaje = Class{}

function Personaje:init(x, y, cfg)
    self.posX, self.posY = x, y
    self.nombre = cfg.nombre or "?"
    self.lineas = cfg.lineas or { "..." }
    self.despues = cfg.despues     -- lo que dice después de haber entregado
    self.entrega = cfg.entrega
    self.clave = cfg.clave
    self.alcance = 12
    self.tiempo = 0

    self.tex = nil
    self.cuadros = {}   -- animación con archivos sueltos
    self.quads = nil    -- animación con tira
    local a = cfg.animacion
    if a then
        local desde = a.desde or 1
        for i = desde, desde + a.frames - 1 do
            local img = cargarImagen(string.format(a.patron, i), "nearest")
            if img then table.insert(self.cuadros, img) end
        end
        self.fps = a.fps or 6
    elseif cfg.sprite then
        self.tex = cargarImagen(cfg.sprite, "nearest")
        local t = cfg.tira
        if t and self.tex then
            self.fw, self.fh = self.tex:getWidth() / t.frames, self.tex:getHeight()
            self.quads = {}
            for i = 0, t.frames - 1 do
                self.quads[i + 1] = love.graphics.newQuad(i * self.fw, 0, self.fw, self.fh, self.tex:getDimensions())
            end
            self.fps = t.fps or 4
        end
    end
end

function Personaje:Actualizar(dt)
    self.tiempo = self.tiempo + dt
end

function Personaje:Cerca(jugador)
    return math.abs(jugador.posX - self.posX) <= self.alcance
       and math.abs(jugador.posY - self.posY) <= self.alcance
end

function Personaje:Dibujar(cerca)
    local x, y = redondear(self.posX), redondear(self.posY)
    local img = self.tex
    if #self.cuadros > 0 then
        img = self.cuadros[math.floor(self.tiempo * self.fps) % #self.cuadros + 1]
    end
    love.graphics.setColor(1, 1, 1)
    if self.quads then
        local q = self.quads[math.floor(self.tiempo * self.fps) % #self.quads + 1]
        love.graphics.draw(self.tex, q, x, y, 0, 1, 1, self.fw / 2, self.fh / 2)
    elseif img then
        love.graphics.draw(img, x, y, 0, 1, 1, img:getWidth() / 2, img:getHeight() / 2)
    else
        love.graphics.setColor(0.9, 0.3, 0.8)
        love.graphics.rectangle("fill", x - 4, y - 4, 8, 8)
        love.graphics.setColor(1, 1, 1)
        love.graphics.setFont(fuentes.get(8))
        love.graphics.printf(self.nombre, x - 20, y - 14, 40, "center")
    end
    if cerca then
        local ico = cargarImagen("assets/spacebar.png", "nearest")
        if ico then
            love.graphics.setColor(1, 1, 1)
            love.graphics.draw(ico, ventana.ancho - ico:getWidth() - 6,
                                    ventana.alto - 12 - ico:getHeight() - 2)
        else
            love.graphics.setFont(fuentes.get(8))
            love.graphics.printf("ESPACIO", 0, ventana.alto - 12 - 10, ventana.ancho - 6, "right")
        end
    end
end