-- Pantalla de créditos (provisoria). Los renglones suben solos; al llegar al final se detienen.
-- ESPACIO o flecha abajo (mantener) aceleran. ENTER o ESC vuelven al título.
-- La música de la última sala sigue sonando.
EstadoCreditos = Class{__includes = Estado}

local VEL = 14      -- velocidad de subida, en píxeles por segundo
local LH = 12       -- alto de cada renglón

-- { texto, estilo }   estilo: "titulo" (amarillo), "sub" (gris) o nada (blanco)
local LINEAS = {
    { "CRÉDITOS", "titulo" },
    { "" },
    { "Diseño y programación", "sub" },
    { "Emilio Leandro Gómez Viera" },
    { "" },
    { "Arte", "sub" },
    { "Dibujos propios en papel," },
    { "LibreSprite y Tiled" },
    { "" },
    { "Música y sonido", "sub" },
    { "Síntesis y grabaciones" },
    { "Ardour y plugins libres" },
    { "" },
    { "Motor", "sub" },
    { "LÖVE 11.5" },
    { "" },
    { "Librerías", "sub" },
    { "HUMP, STI, bump.lua" },
    { "" },
    { "Fuente", "sub" },
    { "Press Start 2P" },
    { "" },
    { "Marco teórico", "sub" },
    { "Salen y Zimmerman" },
    { "Rules of Play, 2004" },
    { "" },
    { "Gracias por jugar", "titulo" },
}

function EstadoCreditos:ingresar()
    self.desplazamiento = 0
    self.reloj = 0
    -- al final, el último renglón queda en el medio de la pantalla
    self.maximo = (#LINEAS - 1) * LH + ventana.alto / 2
end

function EstadoCreditos:actualizar(dt)
    self.reloj = self.reloj + dt
    local rapido = love.keyboard.isDown("space", "down") and 4 or 1
    self.desplazamiento = math.min(self.desplazamiento + dt * VEL * rapido, self.maximo)
end

function EstadoCreditos:dibujar()
    love.graphics.setCanvas(lienzo)
    love.graphics.clear(0.1, 0.09, 0.14)
    love.graphics.setFont(fuentes.get(8))

    for i, l in ipairs(LINEAS) do
        local y = ventana.alto - self.desplazamiento + (i - 1) * LH
        if y > -LH and y < ventana.alto then
            if l[2] == "titulo" then love.graphics.setColor(1, 0.8, 0.3)
            elseif l[2] == "sub" then love.graphics.setColor(0.6, 0.6, 0.7)
            else love.graphics.setColor(1, 1, 1) end
            love.graphics.printf(l[1], 0, math.floor(y), ventana.ancho, "center")
        end
    end

    if self.desplazamiento >= self.maximo and math.floor(self.reloj * 1.5) % 2 == 0 then
        love.graphics.setColor(0.6, 0.6, 0.7)
        love.graphics.printf("ENTER para volver", 0, 122, ventana.ancho, "center")
    end
    love.graphics.setColor(1, 1, 1)

    love.graphics.setCanvas()
    love.graphics.draw(lienzo, 0, 0, 0, ventana.escala, ventana.escala)
end

function EstadoCreditos:inputsJuego(key, repetida)
    if repetida then return end
    if key == "return" or key == "escape" then
        MaqEstadoGlobal:cambiar("titulo")
    end
end