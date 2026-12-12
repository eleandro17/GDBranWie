-- Definición de los NPC. La clave es el Name del rectángulo en la capa "npc" de Tiled.
-- Cada NPC: sprite (+ tira) o animacion, lineas, y opcionalmente despues y entrega.
--   sprite = "assets/x.png"                                   imagen fija
--   sprite = "assets/x.png", tira = { frames = 2, fps = 2 }   tira horizontal de cuadros
--   animacion = { patron = "assets/x%d.png", frames = 6, fps = 6 }   cuadros sueltos
-- La clave no puede repetirse dentro de una misma sala.

return {
    Edo = {
        sprite = "assets/edo.png", tira = { frames = 2, fps = 2 },
        entrega = "Transform1",
        lineas = { "Hola corazón. Fijate si te sirve esto" },
        despues = { "Anda probando, no lo desperdicies" },
    },

    Kolke = {
        sprite = "assets/kolke.png", tira = { frames = 2, fps = 2 },
        lineas = {
            "Y? Pensaste? Por qué GemInI esta en inglés?",
            "GemInI (Joya-En-Mi). Lo valioso en mi. Osea en vos",
            "No es que sea verdadero, sino que lo es para vos, para tu camino",
            "Es para que descubras un significado colateral",
            "Cuando una unidad del idioma se fractura, podes rearmar sus simbolos",
        },
    },
    Oiseaux = {
        sprite = "assets/oiseaux.png", tira = { frames = 2, fps = 4 },
        lineas = {
            "Linghera es tu equipaje, el contenedor de tus deseos",
            "Asi como vienen , se van, pero no por eso son menos importantes",
        },
    },
    pescador = {
        sprite = "assets/pescador.png", tira = { frames = 2, fps = 2 },
        lineas = {
            "Tu piel igual que la mia, del marrón como río y de la tierra",
            "Despues de eso, nada puede hacerte sentir menos",
        },
    },
    ultimoself = {
        sprite = "assets/ultimoself.png", tira = { frames = 2, fps = 2 },
        lineas = {
            "Braun Wie, No será Brownie??",
            "Yo que vos averiguaría... ",
            "Segura que es tu verdadero nombre?"
        },
    },
}