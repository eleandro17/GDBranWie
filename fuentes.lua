-- Fuentes con caché. Usa PressStart2P si está en assets; si no, la de LÖVE.
fuentes = { ruta = "assets/PressStart2P-Regular.ttf", cache = {} }

function fuentes.get(tam)
    if not fuentes.cache[tam] then
        local f
        if existe(fuentes.ruta) then f = love.graphics.newFont(fuentes.ruta, tam)
        else f = love.graphics.newFont(tam) end
        f:setFilter("nearest", "nearest")
        fuentes.cache[tam] = f
    end
    return fuentes.cache[tam]
end

-- Fuente para texto dibujado a resolución de ventana (fuera del lienzo).
-- tamCanvas: alto deseado medido en píxeles del lienzo.
function fuentes.ventana(tamCanvas)
    local px = math.max(8, math.floor(tamCanvas * ventana.escala / 8 + 0.5) * 8)
    return fuentes.get(px)
end
