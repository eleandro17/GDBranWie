-- Pantalla de opciones: volumen de la música de fondo. Se entra con O desde el título.
-- IZQ/DER cambian el volumen en pasos de 10%. ESC o ENTER vuelven al título.
-- Arte opcional (si el archivo existe se usa, si no queda la versión simple):
--   assets/opciones.png          fondo de 240x136
--   assets/volumen_branwie.png   icono de cada paso de la barra
EstadoOpciones = Class{__includes = Estado}

local PASOS = 10
local MUSICA_PRUEBA = "assets/musicafondo.ogg"   -- suena acá para poder oír el cambio

-- Ajustes del arte
local CUADROS = 2             -- poné 2 si el icono trae dos cuadros en tira: 1º lleno, 2º vacío
local SEP = 2                 -- separación entre iconos, en píxeles
local BARRA_Y = 70            -- altura de la barra
local MOSTRAR_TEXTOS = true  -- con fondo propio, ¿mostrar igual los textos del código?

local function nivel()
    return math.floor(ajustes.volumen * PASOS + 0.5)
end

function EstadoOpciones:ingresar()
    musica.poner(MUSICA_PRUEBA)
    self.fondo = cargarImagen("assets/opciones.png", "nearest")
    self.icono = cargarImagen("assets/edo.png", "nearest")
    if self.icono then
        self.iw, self.ih = self.icono:getWidth() / CUADROS, self.icono:getHeight()
        self.quads = {}
        for i = 0, CUADROS - 1 do
            self.quads[i + 1] = love.graphics.newQuad(i * self.iw, 0, self.iw, self.ih, self.icono:getDimensions())
        end
    end
end

function EstadoOpciones:DibujarBarra(n)
    if self.icono then
        -- si no entran en pantalla, se achican todos juntos
        local total = PASOS * self.iw + (PASOS - 1) * SEP
        local esc = 1
        if total > ventana.ancho - 14 then esc = (ventana.ancho - 16) / total end
        local w = self.iw * esc
        local paso = w + SEP * esc
        local x0 = math.floor((ventana.ancho - (PASOS * w + (PASOS - 1) * SEP * esc)) / 2)
        for i = 1, PASOS do
            local x = x0 + (i - 1) * paso
            if i <= n then
                love.graphics.setColor(1, 1, 1, 1)
                love.graphics.draw(self.icono, self.quads[1], x, BARRA_Y, 0, esc, esc)
            elseif CUADROS >= 2 then
                love.graphics.setColor(1, 1, 1, 1)
                love.graphics.draw(self.icono, self.quads[2], x, BARRA_Y, 0, esc, esc)
            else
                love.graphics.setColor(1, 1, 1, 0.25)      -- vacío: el mismo icono, atenuado
                love.graphics.draw(self.icono, self.quads[1], x, BARRA_Y, 0, esc, esc)
            end
        end
        love.graphics.setColor(1, 1, 1, 1)
        return
    end

    -- sin icono: casilleros
    local ancho, sep = 10, 2
    local total = PASOS * ancho + (PASOS - 1) * sep
    local x0 = math.floor((ventana.ancho - total) / 2)
    for i = 1, PASOS do
        local x = x0 + (i - 1) * (ancho + sep)
        if i <= n then
            love.graphics.setColor(1, 0.8, 0.3)
            love.graphics.rectangle("fill", x, BARRA_Y, ancho, 8)
        else
            love.graphics.setColor(0.35, 0.3, 0.45)
            love.graphics.rectangle("line", x + 0.5, BARRA_Y + 0.5, ancho - 1, 7)
        end
    end
    love.graphics.setColor(1, 1, 1)
end

function EstadoOpciones:dibujar()
    love.graphics.setCanvas(lienzo)
    love.graphics.clear(0.1, 0.09, 0.14)
    love.graphics.setColor(1, 1, 1)
    if self.fondo then love.graphics.draw(self.fondo, 0, 0) end

    local textos = MOSTRAR_TEXTOS or not self.fondo
    local n = nivel()

    if textos then
        love.graphics.setFont(fuentes.get(10))
        love.graphics.setColor(paleta[3])
        -- love.graphics.printf("OPCIONES", 0, 14, ventana.ancho, "center")
        -- love.graphics.setFont(fuentes.get(8))
        -- love.graphics.setColor(1, 1, 1)
        --love.graphics.printf("SONIDO de AMBIENTE", 0, BARRA_Y - 16, ventana.ancho, "center")
    end

    self:DibujarBarra(n)

    if textos then
        love.graphics.setFont(fuentes.get(8))
        love.graphics.setColor(paleta[4])
        
        local bajada = self.icono and (self.ih + 8) or 16
        love.graphics.printf(string.format("%d%%", n * 10), 0, BARRA_Y + bajada, ventana.ancho, "center")
        love.graphics.setColor(0.6, 0.6, 0.7)
        --love.graphics.printf("IZQ/DER cambiar  ESC volver", 0, 120, ventana.ancho, "center")
        love.graphics.setColor(1, 1, 1)
    end

    love.graphics.setCanvas()
    love.graphics.draw(lienzo, 0, 0, 0, ventana.escala, ventana.escala)
end

function EstadoOpciones:inputsJuego(key)
    local n = nivel()
    if key == "left" then
        n = math.max(0, n - 1)
    elseif key == "right" then
        n = math.min(PASOS, n + 1)
    elseif key == "escape" or key == "return" then
        MaqEstadoGlobal:cambiar("titulo")
        return
    else
        return
    end
    ajustes.volumen = n / PASOS
    musica.actualizarVolumen()
end