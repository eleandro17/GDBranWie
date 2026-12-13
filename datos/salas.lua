-- Orden de este arreglo = orden del recorrido y del menú.
-- Cada sala tiene un mapa de Tiled (mapa/xxx.lua) y una sala `siguiente`.
-- Las FICHAS se ubican en Tiled (capa de objetos "ficha", con el Name = clave de contenido.lua).
-- Si el archivo del mapa todavía no existe, se genera una sala provisoria
-- (rectángulo vacío con una puerta a la siguiente), así se puede probar el recorrido.

local T = 8
local function centro(n) return n * T + T / 2 end
-- ficha(...) queda como alternativa para una sala sin mapa o sin capa "ficha"
local function ficha(tx, ty, contenido) return { tipo = "ficha", x = centro(tx), y = centro(ty), contenido = contenido } end
local function spawn(tx, ty, desde)     return { tipo = "spawn", x = centro(tx), y = centro(ty), desde = desde } end
local function puerta(tx, ty, destino)  return { tipo = "puerta", x = tx * T, y = ty * T, w = T, h = T, destino = destino } end
local MUSICA_B = "assets/fm1_coral.ogg"
local MUSICA_C = MUSICA_B       -- cambiar por "assets/archivo.ogg"

-- zona invisible: al pisarla se abre un diálogo (texto puede ser un string o una lista de strings)
local function disparador(tx, ty, tw, th, texto, visible)
    return { tipo = "disparador", x = tx * T, y = ty * T, w = tw * T, h = th * T, texto = texto, visible = visible }
end
-- local function disparador(tx, ty, tw, th, texto)
--     return { tipo = "disparador", x = tx * T, y = ty * T, w = tw * T, h = th * T, texto = texto }
-- end

-- objeto recogible del puzzle: item = nombre; sprite opcional (por defecto assets/item_<item>.png)
local function objeto(tx, ty, item, sprite)
    return { tipo = "objeto", x = centro(tx), y = centro(ty), item = item, sprite = sprite }
end

-- opciones: mapa, siguiente, musica, volumen, animacion, final, tilesAncho, tilesAlto, paredes = { {x,y,w,h}, ... }
local function sala(id, titulo, entidades, opciones)
    local s = opciones or {}
    s.id, s.titulo, s.entidades = id, titulo, entidades or {}
    return s
end

local function npc(tx, ty, cfg)
    cfg.tipo, cfg.x, cfg.y = "npc", centro(tx), centro(ty)
    return cfg
end

local lista = {
    sala("presentacion1", "Presentacion 1", {},
        { mapa = "mapa/presentacion1.lua", siguiente = "presentacion2" }),

    sala("presentacion2", "Receptores", {},
        { mapa = "mapa/apresentacao.lua", siguiente = "plano" }),

    sala("plano", "Plano de evacuacion", {},
        { mapa = "mapa/evacuacion.lua", siguiente = "inspiraciones" }),

    sala("inspiraciones", "Inspiraciones", {},
        { mapa = "mapa/inspiraciones.lua", siguiente = "mecanicas1" }),

    sala("mecanicas1", "La Historia", {},
        { mapa = "mapa/mecanicas1.lua", siguiente = "mecanicas2" }),

    sala("mecanicas2", "Mecanicas 2", {},
        { mapa = "mapa/mecanicas2.lua", siguiente = "mecanicas3" }),

    sala("mecanicas3", "Mecanicas 3 - Reglas", {},
        { mapa = "mapa/mecanicas3.lua", siguiente = "mecanicas4" }),

    sala("mecanicas4", "Mecanicas 4 - Elecciones", {},
        { mapa = "mapa/mecanicas4.lua", siguiente = "paleta1" }),

    sala("paleta1", "Lo Visual ...", {},
        { mapa = "mapa/paleta1.lua", siguiente = "paleta2" }),

    sala("paleta2", "Los colores", {},
        { mapa = "mapa/paleta2.lua", siguiente = "musica" }),

    sala("musica", "Lo sonoro", {},
        { mapa = "mapa/musica.lua", siguiente = "despedida" }),

    sala("despedida", "Despedida", {},
        { mapa = "mapa/despedida.lua",
          final = { requiere = "Gem in i", contenido = "final", luego = "nivelB1",
                    falta = "Epa... Te falto algo" } }),

    -- ===== NUEVAS SALAS =====

    sala("nivelB1", "Nivel B1",
        { disparador(14, 8, 2, 1, "Yo soy yo... yo soy Vos, somos todos y uno, y aún así debemos continuar",true) },
        { mapa = "mapa/nivelB1.lua", siguiente = "nivelB2", musica = MUSICA_B,
          animacion = { patron = "assets/anim1/frame%02d.png", frames = 13, fps = 8 } }),

    sala("nivelB2", "Nivel B2",
        { npc(10, 8, { nombre = "Edo", sprite = "assets/edo.png", tira = { frames = 2, fps = 2 },
                       entrega = "Transform1",
                       lineas = { "Hola corazón. Fijate si te sirve esto" },
                       despues = { "Anda probando, no lo desperdicies" } }) },
        { mapa = "mapa/nivelB2.lua", siguiente = "nivelB3", musica = MUSICA_B }),

    sala("nivelB3", "Nivel B3", {}, { mapa = "mapa/nivelB3.lua", siguiente = "nivelB4", musica = MUSICA_B }),

    sala("nivelB4", "Nivel B4",
        { npc(12, 6, { nombre = "kolke", sprite = "assets/kolke.png",
                      tira = { frames = 2, fps = 2 },
                      lineas = {
                          "Y...? Pensaste? Por qué GemInI esta en inglés?",
                          "GemInI (Joya-En-Mi). Lo valioso en mi. Osea en vos",
                          "No es que sea verdadero, sino que lo es para vos, para tu camino",
                          "Es para que descubras un significado colateral",
                          "Cuando una unidad del idioma se fractura, podes rearmar sus simbolos",
                      } }) },
        { mapa = "mapa/nivelB4.lua", siguiente = "nivelB5", musica = MUSICA_B }),

    sala("nivelB5", "Nivel B5", {}, { mapa = "mapa/nivelB5.lua", siguiente = "nivelB6", musica = MUSICA_B }),
    sala("nivelB6", "Nivel B6", {}, { mapa = "mapa/nivelB6.lua", siguiente = "nivelB7", musica = MUSICA_B }),
    sala("nivelB7", "Nivel B7", {}, { mapa = "mapa/nivelB7.lua", siguiente = "nivelB8", musica = MUSICA_B }),
    sala("nivelB8", "Nivel B8", {}, { mapa = "mapa/nivelB8.lua", siguiente = "nivelC1", musica = MUSICA_B }),   
    -- ===== SERIE C: cierre del relato =====
        sala("nivelC1", "Nivel C1",{} ,{ mapa = "mapa/nivelC1.lua", siguiente = "nivelC2", musica = MUSICA_C }),
    sala("nivelC2", "Nivel C2", {}, { mapa = "mapa/nivelC2.lua", siguiente = "nivelC3", musica = MUSICA_C }),
    sala("nivelC3", "Nivel C3", {}, { mapa = "mapa/nivelC3.lua", siguiente = "nivelC4", musica = MUSICA_C }),
    sala("nivelC4", "Nivel C4", {}, { mapa = "mapa/nivelC4.lua", musica = MUSICA_C, creditos = true }),   -- última del relato
    }

-- Salas cuyo mapa aún no existe: spawn y puerta provisorios
for _, s in ipairs(lista) do
    if not love.filesystem.getInfo(s.mapa) then
        table.insert(s.entidades, spawn(3, 8))
        if s.siguiente then table.insert(s.entidades, puerta(28, 8, s.siguiente)) end
        if s.siguiente or s.creditos then table.insert(s.entidades, puerta(28, 8, s.siguiente)) end
    end
end

-- Una pista para todas las salas (si una sala define la suya, esa gana)
for _, s in ipairs(lista) do
    s.musica = s.musica or "assets/musicafondo.ogg"
end

return lista
