-- HUD, avisos y diálogos de la sala, dibujados a resolución de ventana (fuera del lienzo).
-- Así el texto puede ser más fino que el de 8 px del lienzo y se adapta al tamaño de la ventana.
-- Se llama después de dibujar el lienzo, con el origen ya movido a la esquina del juego.
hudSala = {}

local TAM_HUD = 6        -- alto del texto, medido en píxeles del lienzo (el lienzo usaba 8)
local ICONO_MAX = 10     -- alto máximo de los íconos del inventario, en píxeles del lienzo

function hudSala.dibujar(estado)
    local E = ventana.escala
    local W, H = ventana.ancho * E, ventana.alto * E
    local fuente = fuentes.ventana(TAM_HUD)
    local fh = fuente:getHeight()
    local pad = math.max(2, math.floor(E))           -- aprox. 1 píxel del lienzo
    love.graphics.setFont(fuente)

    -- ===== HUD (se apaga y se prende con H) =====
    local altoInv = 0
    if ajustes.hud then
        -- barra superior: dónde estoy
        local hb = fh + 2 * pad
        love.graphics.setColor(paleta[11])
        love.graphics.rectangle("fill", 0, 0, W, hb)
        love.graphics.setColor(paleta[9])
        local titulo = estado.sala.titulo
        if estado.idx > 0 then titulo = string.format("%d/%d  %s", estado.idx, #SALAS, titulo) end
        love.graphics.print(titulo, 2 * E, pad)

        -- barra inferior: objetos que llevo
        if #inventario.items > 0 then
            altoInv = 12 * E
            local y0 = H - altoInv
            love.graphics.setColor(paleta[16])
            love.graphics.rectangle("fill", 0, y0, W, altoInv)
            local x = 3 * E
            for _, id in ipairs(inventario.items) do
                local img = cargarImagen("assets/item_" .. id .. ".png", "nearest")
                if img then
                    local esc = E * math.min(1, ICONO_MAX / img:getHeight())
                    love.graphics.setColor(1, 1, 1)
                    love.graphics.draw(img, x, y0 + (altoInv - img:getHeight() * esc) / 2, 0, esc, esc)
                    x = x + img:getWidth() * esc + 2 * E
                else
                    local nombre = inventario.nombre(id)
                    love.graphics.setColor(paleta[15])
                    love.graphics.print(nombre, x, y0 + (altoInv - fh) / 2)
                    x = x + fuente:getWidth(nombre) + 3 * E
                end
            end
            if inventario.puedeTransformar() then
                love.graphics.setColor(paleta[7])
                love.graphics.printf("[T]", 0, y0 + (altoInv - fh) / 2, W - 3 * E, "right")
            end
        end
    end

    -- ===== aviso =====
    if estado.tiempoAviso > 0 then
        local bh = fh * 2 + 2 * pad
        local y = H - altoInv - bh - 2 * E
        love.graphics.setColor(paleta[16])
        love.graphics.rectangle("fill", 2 * E, y, W - 4 * E, bh)
        love.graphics.setColor(paleta[15])
        love.graphics.rectangle("line", 2 * E, y, W - 4 * E, bh)
        love.graphics.printf(estado.aviso, 4 * E, y + pad, W - 8 * E, "center")
    end

    -- ===== diálogo =====
    if estado.dialogo then
        local bh = fh * 3 + 3 * pad
        local y = H - bh - 2 * E
        love.graphics.setColor(paleta[14])
        love.graphics.rectangle("fill", 2 * E, y, W - 4 * E, bh)
        love.graphics.setColor(paleta[2])
        love.graphics.rectangle("line", 2 * E, y, W - 4 * E, bh)
        love.graphics.printf(estado.dialogo.lineas[estado.dialogo.i], 4 * E, y + pad, W - 8 * E, "left")
    end

    love.graphics.setColor(1, 1, 1)
end