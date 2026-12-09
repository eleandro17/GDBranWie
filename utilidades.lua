function redondear(n)
    return math.floor(n + 0.5)
end

function existe(ruta)
    return ruta ~= nil and love.filesystem.getInfo(ruta) ~= nil
end

-- Devuelve la imagen o nil si el archivo no existe (así se puede probar sin assets)
local cacheImg = {}
function cargarImagen(ruta, filtro)
    if not existe(ruta) then return nil end
    if not cacheImg[ruta] then cacheImg[ruta] = love.graphics.newImage(ruta) end
    filtro = filtro or "nearest"
    cacheImg[ruta]:setFilter(filtro, filtro)
    return cacheImg[ruta]
end

function clampCamara(cam, mapaAnchoPx, mapaAltoPx, viewW, viewH)
    local zoom = cam.scale or 1
    local vw, vh = viewW / zoom, viewH / zoom
    local x, y = cam.x, cam.y

    if mapaAnchoPx <= vw then x = mapaAnchoPx / 2
    else x = math.max(vw / 2, math.min(mapaAnchoPx - vw / 2, x)) end

    if mapaAltoPx <= vh then y = mapaAltoPx / 2
    else y = math.max(vh / 2, math.min(mapaAltoPx - vh / 2, y)) end

    cam:lookAt(x, y)
end

-- efectos de sonido cortos: se cargan una vez y se pueden repetir
local cacheSfx = {}
function sonar(ruta, volumen)
    if not existe(ruta) then return end
    local s = cacheSfx[ruta]
    if not s then
        s = love.audio.newSource(ruta, "static")
        cacheSfx[ruta] = s
    end
    s:setVolume(volumen or 0.6)
    s:stop()
    s:play()
end

paleta = {
    { 0,     0,     0     },   --  1  (0, 0, 0)        #000000
    { 0.298, 0.204, 0.208 },   --  2  (76, 52, 53)     #4C3435
    { 0.69,  0.047, 0.22  },   --  3  (176, 12, 56)    #B00C38
    { 0.282, 0.329, 0.329 },   --  4  (72, 84, 84)     #485454
    { 0.337, 0.333, 0.635 },   --  5  (86, 85, 162)    #5655A2
    { 0.573, 0.337, 0.169 },   --  6  (146, 86, 43)    #92562B
    { 0.514, 0.624, 0.812 },   --  7  (131, 159, 207)  #839FCF
    { 0.502, 0.502, 0.471 },   --  8  (128, 128, 120)  #808078
    { 0.337, 0.612, 0.337 },   --  9  (86, 156, 86)    #569C56
    { 0.804, 0.576, 0.451 },   -- 10  (205, 147, 115)  #CD9373
    { 0.839, 0.949, 0.286 },   -- 11  (214, 242, 73)   #D6F249
    { 0.545, 0.647, 0.69  },   -- 12  (139, 165, 176)  #8BA5B0
    { 0.839, 0.529, 0.576 },   -- 13  (214, 135, 147)  #D68793
    { 0.612, 0.8,   0.278 },   -- 14  (156, 204, 71)   #9CCC47
    { 0.929, 0.902, 0.784 },   -- 15  (237, 230, 200)  #EDE6C8 casi blanco
    { 0.082, 0.09,  0.078 },   -- 16  (21, 23, 20)     #151714 casi negro
}