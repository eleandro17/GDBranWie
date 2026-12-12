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

function love.load()
    love.window.setTitle("Braun Wie GDd- UXUIHUD")
    love.window.setMode(ventana.ancho * ventana.escala, ventana.alto * ventana.escala)
    love.graphics.setDefaultFilter("nearest", "nearest")
    lienzo = love.graphics.newCanvas(ventana.ancho, ventana.alto)
    love.keyboard.setKeyRepeat(true)   -- mantener flecha = seguir caminando
    MaqEstadoGlobal:cambiar("titulo")
end

function love.keypressed(key, scancode, repetida)
    local estado = MaqEstadoGlobal.actual
    if estado.inputsJuego then estado:inputsJuego(key, repetida) end
end

function love.update(dt)
    MaqEstadoGlobal.actual:actualizar(dt)
end

function love.draw()
    MaqEstadoGlobal.actual:dibujar()
end
