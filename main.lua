require "dependencias"


ventana = { ancho = 240, alto = 136, escala = 3 }

ajustes = { hud = true, volumen = 1 }
 

MaqEstadoGlobal = MaqEstados{
    ["titulo"] = function() return EstadoTitulo() end,
    ["menu"] = function() return EstadoMenu() end,
    ["sala"] = function() return EstadoSala() end,
    ["opciones"] = function() return EstadoSettingas() end, -- cambiar por el id por AYUDA
    ["config"] = function() return EstadoOpciones() end,
    ["creditos"] = function() return EstadoCreditos() end,
}

-- Escala y posición del lienzo según el tamaño real de la ventana
ventana.enteroEscala = true    -- true: píxeles nítidos (con barras negras). false: llena toda la pantalla

function ajustarVentana()
    local w, h = love.graphics.getDimensions()
    local esc = math.min(w / ventana.ancho, h / ventana.alto)
    if ventana.enteroEscala then esc = math.max(1, math.floor(esc)) end
    ventana.escala = esc
    ventana.ox = math.floor((w - ventana.ancho * esc) / 2)
    ventana.oy = math.floor((h - ventana.alto * esc) / 2)
end

function alternarPantallaCompleta()
    love.window.setFullscreen(not love.window.getFullscreen(), "desktop")
    ajustarVentana()
end

function love.resize() ajustarVentana() end

function love.load()
    love.window.setTitle("Braun Wie GDd- UXUIHUD")
    --love.window.setMode(ventana.ancho * ventana.escala, ventana.alto * ventana.escala)
    love.window.setMode(ventana.ancho * ventana.escala, ventana.alto * ventana.escala,
        { resizable = true, minwidth = ventana.ancho, minheight = ventana.alto })
    ajustarVentana()
    love.graphics.setDefaultFilter("nearest", "nearest")
    lienzo = love.graphics.newCanvas(ventana.ancho, ventana.alto)
    love.keyboard.setKeyRepeat(true)   -- mantener flecha = seguir caminando
    MaqEstadoGlobal:cambiar("titulo")
end

function love.keypressed(key, scancode, repetida)
    if key == "f11" then alternarPantallaCompleta() return end
    local estado = MaqEstadoGlobal.actual
    if estado.inputsJuego then estado:inputsJuego(key, repetida) end
end

function love.update(dt)
    MaqEstadoGlobal.actual:actualizar(dt)
end

function love.draw()
    MaqEstadoGlobal.actual:dibujar()
end
