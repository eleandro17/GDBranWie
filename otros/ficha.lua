-- Objeto del mundo que, al acercarse y apretar ESPACIO, abre una ficha larga.
-- Sprite: tira horizontal de FRAMES cuadros en un solo PNG.
--   1) el que se pase a mano, 2) assets/ficha_<clave>.png (por ejemplo ficha_nivelB8.png),
--   3) el de siempre (DEFAULT). Si no hay ninguno, un cuadrado amarillo.
Ficha = Class{}

local DEFAULT = "assets/cactusa.png"
local FRAMES, FPS = 2, 3     -- cuadros de la tira y velocidad (cuadros por segundo)

function Ficha:init(x, y, idContenido, sprite)
    self.posX, self.posY = x, y
    self.contenido = idContenido
    self.tex = cargarImagen(sprite or ("assets/ficha_" .. tostring(idContenido) .. ".png"), "nearest")
            or cargarImagen(DEFAULT, "nearest")
    if self.tex then
        self.fw, self.fh = self.tex:getWidth() / FRAMES, self.tex:getHeight()
        self.quads = {}
        for i = 0, FRAMES - 1 do
            self.quads[i + 1] = love.graphics.newQuad(i * self.fw, 0, self.fw, self.fh, self.tex:getDimensions())
        end
    end
    self.tiempo = love.math.random() * 6
    self.alcance = 12
end

function Ficha:Actualizar(dt)
    self.tiempo = self.tiempo + dt
end

function Ficha:Cerca(jugador)
    return math.abs(jugador.posX - self.posX) <= self.alcance
       and math.abs(jugador.posY - self.posY) <= self.alcance
end

function Ficha:Dibujar(cerca)
    local y = self.posY + math.sin(self.tiempo * 3) * 1.5
    love.graphics.setColor(1, 1, 1)
    if self.tex then
        local q = self.quads[math.floor(self.tiempo * FPS) % FRAMES + 1]
        love.graphics.draw(self.tex, q, redondear(self.posX), redondear(y), 0, 1, 1, self.fw / 2, self.fh / 2)
    else
        love.graphics.setColor(1, 0.8, 0.3)
        love.graphics.rectangle("fill", redondear(self.posX) - 4, redondear(y) - 4, 8, 8)
        love.graphics.setColor(0.1, 0.1, 0.1)
        love.graphics.rectangle("line", redondear(self.posX) - 4, redondear(y) - 4, 8, 8)
        love.graphics.setColor(1, 1, 1)
    end
    if cerca then
        local img = cargarImagen("assets/spacebar.png", "nearest")
        if img then
            love.graphics.setColor(1, 1, 1)
            love.graphics.draw(img, ventana.ancho - img:getWidth() - 6,
                                    ventana.alto - 12 - img:getHeight() - 2)
        else
            love.graphics.setFont(fuentes.get(8))
            love.graphics.printf("ESPACIO", 0, ventana.alto - 12 - 10, ventana.ancho - 6, "right")
        end
    end
end