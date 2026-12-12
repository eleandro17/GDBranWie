Class = require "lib.class"   -- HUMP
STI   = require "lib.sti"
CAM   = require "lib.camera"
BUMP  = require "lib.bump"

require "utilidades"

require "inventario"        --

require "fuentes"
require "hudSala"
require "musica"
require "jugador"
require "otros.ficha"
require "otros.personaje"                                 -- junto a otros.ficha


require "otros.objeto"      --
require "otros.fichaLarga"

require "estados.estado"
require "estados.maqEstados"
require "estados.estadoMenu"
require "estados.estadoTitulo"
require "estados.estadoOpciones"
require "estados.estadoSala"
require "estados.estadoSettingas"
require "estados.estadoCreditos"
require "animacion"

SALAS     = require "datos.salas"
CONTENIDO = require "datos.contenido"
COMBINACIONES = require "datos.combinaciones"
TRANSFORMACIONES = require "datos.transformaciones"       -- junto a SALAS y CONTENIDO
NPCS = require "datos.npcs"
