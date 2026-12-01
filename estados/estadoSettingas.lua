-- Pantalla de opciones (provisoria): una sala con un NPC que explica los ajustes con diálogos.
-- Se entra desde el menú con la tecla O, y ESC vuelve al menú.
-- Si existe mapa/opciones.lua se usa ese mapa; si no, se genera una sala vacía.
EstadoSettingas = Class{__includes = EstadoSala}

local SALA_OPCIONES = {
    id = "opciones", titulo = "Ayuda",
    mapa = "mapa/opciones.lua",
    musica = "assets/ambient_uxuihud.ogg",   
    entidades = {
        { tipo = "spawn", x = 28, y = 68 },
        { tipo = "npc", x = 124, y = 68, nombre = "Npc", animacion = { patron = "assets/anim2/uxuihud%d.png", frames = 6, fps = 6 },
          lineas = {
              "Hola Bran, mi nombre es UXuiHUD",
              "Te voy a ayudar a que te sientas cómoda con la pantalla",
              "Con H apagás o prendés el HUD mientras jugás.",
              "C te muestra un cartelito con los controles.",
              "Con ESC volvés al menú.",
              "No es parte de mi rol ayudarte a resolver esta historia",
              "Todo esta en orden, y según los designios..."
          } },
    },
}

function EstadoSettingas:ingresar(parametros)
    EstadoSala.ingresar(self, { sala = SALA_OPCIONES })
end