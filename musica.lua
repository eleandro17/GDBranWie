-- Una sola pista a la vez; si la sala siguiente usa la misma, no se reinicia.
-- El volumen final = volumen base de la pista x ajustes.volumen (0 a 1, desde Opciones).
musica = { fuente = nil, ruta = nil, base = 0.3 }

local function volumenGeneral()
    return (ajustes and ajustes.volumen) or 1
end

function musica.actualizarVolumen()
    if musica.fuente then musica.fuente:setVolume(musica.base * volumenGeneral()) end
end

function musica.poner(ruta, volumen)
    if ruta == musica.ruta then return end
    if musica.fuente then musica.fuente:stop() end
    musica.fuente, musica.ruta = nil, ruta
    musica.base = volumen or 0.3
    if existe(ruta) then
        musica.fuente = love.audio.newSource(ruta, "stream")
        musica.fuente:setLooping(true)
        musica.actualizarVolumen()
        musica.fuente:play()
    end
end