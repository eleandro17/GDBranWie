-- Pantalla de título: se ve al abrir el juego. ENTER o ESPACIO pasan al menú.
-- Fondo opcional: assets/titulo.png (240x136). Sin imagen, queda un fondo liso con marco.
EstadoTitulo = Class{__includes = Estado}

local TITULO    = "BRANWIE GDd"          
-- local SUBTITULO = "un GDD jugable"
local AUTOR     = "Emilio Leandro Gómez Viera"

function EstadoTitulo:ingresar()
    musica.poner(nil)
    self.tiempo = 0
end

function EstadoTitulo:actualizar(dt)
    self.tiempo = self.tiempo + dt
end

function EstadoTitulo:dibujar()
    love.graphics.setCanvas(lienzo)
    love.graphics.clear(0.1, 0.09, 0.14)

    local fondo = cargarImagen("assets/titulo.png", "nearest")
    if fondo then love.graphics.draw(fondo, 0, 0) end

    love.graphics.setColor(0.35, 0.3, 0.45)
    love.graphics.rectangle("line", 4.5, 4.5, ventana.ancho - 9, ventana.alto - 9)   -- marco

    love.graphics.setColor(1, 1, 1)
   

    love.graphics.setCanvas()
    love.graphics.draw(lienzo, 0, 0, 0, ventana.escala, ventana.escala)
end

function EstadoTitulo:inputsJuego(key, repetida)
    if repetida then return end
    if key == "return" or key == "space" then
        MaqEstadoGlobal:cambiar("menu")
    elseif key == "escape" then
        love.event.quit()
    elseif key == "o" then
        MaqEstadoGlobal:cambiar("config")    
    end
end