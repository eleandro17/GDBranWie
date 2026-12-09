# GDBranWie

GDD (High Concept) jugable. O aventura gráfica en diseño. Un juego top-down hecho con LOVE2D

> Autoría y materia: Emilio Leandro Gómez Viera

## Cómo jugarlo

**Con LÖVE instalado** (versión **11.5**; Debian/Ubuntu: `sudo apt install love`), desde la carpeta del proyecto:

```
love .
```

También se puede abrir el archivo `GDD.love`: en Linux con `love GDD.love`, y en Windows arrastrándolo sobre `love.exe` (o con doble clic si LÖVE está instalado). Descarga de LÖVE: [love2d.org](https://love2d.org).


## Controles
 
| Tecla | Acción |
|---|---|
| Flechas | Caminar, de a un paso |
| Espacio | Leer una ficha cercana, hablar con un NPC, pasar de página |
| Espacio o Enter | Avanzar o cerrar un diálogo |
| `<` `>` | Página anterior / siguiente dentro de una ficha |
| `T` | Transformar los objetos que lo permitan (con el transformador en el inventario) |
| `H` | Apagar o prender el HUD |
| `C` (mantener) | Mostrar los controles |
| `A` | Abrir la ayuda (en el menú) |
| `O` | Abrir el enlace de la ficha (dentro de una ficha) |
| Esc | Cerrar la ficha o el diálogo, o volver al menú |
| Enter | Entrar a la sala elegida (menú) / pasar del título al menú |
| `O` | Abrir las opciones (en el título) |

## Pantallas
 
| Pantalla | Qué es |
|---|---|
| **Título** | Se ve al abrir el juego. Enter o Espacio pasan al menú. |
| **Opciones** | Se abre con `O` desde el título. Ajusta el volumen de la música de fondo. |
| **Menú** | Lista las salas y permite saltar a cualquiera. La tecla `A` abre la ayuda. |
| **Ayuda** | Una sala con un NPC que explica el HUD y los controles con diálogos. Esc vuelve al menú. |
| **Juego** | El recorrido por las salas, con su HUD. |


## Recorrido


El menú lista las salas y permite saltar a cualquiera. Jugando, cada sala tiene una puerta a la siguiente:

Presentación 1 → Receptores → Plano de evacuación → Inspiraciones → La Historia → Mecánicas 2 → 3 → 4 → Lo Visual → Los colores → Lo sonoro → Despedida

**Puzzle:** hay objetos escondidos en distintas salas. Al juntar las piezas `gem`, `in` e `I` se combinan solas en una palabra nueva. El inventario se ve abajo en pantalla.

**Última puerta:** con la palabra armada en el inventario, la puerta de Despedida abre la ficha final. Sin ella, devuelve al inicio, conservando lo ya recogido.

### Nivel B (Nivel B1 a B8)
 
Una continuación del recorrido, con música propia:
 
- **Nivel B1:** una animación a pantalla casi completa y un diálogo que se abre al pisar el centro.
- **Nivel B2:** un NPC entrega el transformador (`T1`).
- **Niveles B3 a B7:** nueva dinámica de objetos. Hay que volver a juntar `gem`, `in` e `I`, y con la tecla `T` cambian de sentido: la gema se vuelve Bagayo, el conector `in` se vuelve Linga y la `I` se vuelve Palo. Juntos forman la Linghera.
- **Nivel B8:** la ficha final de la serie.

## HUD
 
- **Barra superior:** número y título de la sala.
- **Barra inferior:** objetos que llevo, con su ícono, y `[T]` cuando hay algo para transformar.
- **Indicadores:** el cartel de Espacio al acercarse a una ficha o un NPC, la caja de avisos y la caja de diálogo.
- Con `H` se apagan las dos barras. Los avisos y los diálogos se ven siempre, porque son parte de la narración.

## Estructura del proyecto
 
```
main.lua            arranque y ventana (lienzo 240x136, escala x3)
dependencias.lua    librerías y módulos
inventario.lua      objetos, combinaciones y transformaciones
animacion.lua       animación por cuadros sueltos (PNG)
jugador.lua         movimiento por pasos y sprite
estados/            título, menú, opciones y sala genérica
otros/              ficha, panel de lectura (fichaLarga), objeto, personaje (NPC)
datos/
  salas.lua         orden del recorrido, mapa, música y sala siguiente
  contenido.lua     todo el texto del GDD, en páginas
  combinaciones.lua recetas que se arman solas
  transformaciones.lua cambios de sentido con la tecla T
mapa/               mapas exportados de Tiled (.lua) y sus tilesets (.png)
assets/             imágenes, animaciones, fuente y música
lib/                librerías 
```
 
## Cómo agregar o cambiar contenido
 
- **Texto de una ficha:** se edita en `datos/contenido.lua`. Cada ficha tiene páginas con `titulo`, `texto` y, opcionalmente, `imagen`. Una página con imagen y sin texto muestra la imagen a todo el ancho.
- **Una sala nueva:** una entrada más en `datos/salas.lua`, con su `mapa` y su `siguiente`. Si el mapa todavía no existe, el juego genera una sala provisoria para poder probar el recorrido. Opciones de cada sala:
  - `mapa`: archivo de Tiled exportado a Lua.
  - `siguiente`: id de la sala a la que lleva su puerta.
  - `musica`: pista de la sala. Si la sala siguiente usa la misma, no se reinicia; si usa otra, cambia.
  - `animacion`: animación de fondo (ver abajo).
  - `final`: condición de la última puerta (`requiere`, `contenido`, `luego`, `falta`).
- **Una ficha:** en Tiled, un rectángulo de 8x8 en la capa `objeto` cuyo **Name** es la clave de `contenido.lua`. También se puede poner desde `salas.lua` con `ficha(tx, ty, "clave")`.
- **Un objeto del puzzle:** en Tiled, un rectángulo de 8x8 en la capa `objeto` cuyo **Name** es el nombre del objeto. Ícono y sprite opcionales: `assets/item_<nombre>.png`.
- **Un NPC:** en `salas.lua`, con `npc(...)`: nombre, sprite o animación, líneas de diálogo y, si corresponde, el objeto que entrega. Entrega una sola vez.
- **Una animación de fondo:** cuadros PNG sueltos numerados, configurados con `animacion = { patron = "assets/anim1/frame%02d.png", frames = 13, fps = 8 }`. Se dibuja centrada en la sala.
- **Un diálogo por posición:** un `disparador(...)` en la lista de entidades de la sala. Al pisar su zona se abre el texto, una vez por visita.
- **Una receta nueva:** una línea en `datos/combinaciones.lua` (con `unica = true` si debe armarse una sola vez).
- **Una transformación nueva:** una regla en `datos/transformaciones.lua`: el objeto que la habilita y los cambios.
## Mapas (Tiled)
 
- Tiles de 8x8, mapas no infinitos.
- Capas que lee el juego: tiles (se dibujan todas), `paredes` (colisiones), `puerta`, `spawn` y `objeto`.
- Se editan los `.tmx` y se **exportan a Lua** en `mapa/`. El juego solo lee los `.lua`.
- El destino de cada puerta lo define `siguiente` en `datos/salas.lua`, no las propiedades del mapa.
- Los nombres de archivo van en minúscula, tal cual figuran en `salas.lua`: en Linux importan las mayúsculas.
## Build
 
1. `.love`: zip del proyecto con `main.lua` en la raíz (sin `.git`, `.vscode` ni `.tmx`).
2. Windows, opcional (ejecutable propio): `cat love.exe GDD.love > GDD.exe` con el `love.exe` de la misma versión (11.5), y copiar las DLLs de LÖVE al lado.


## Créditos

- Motor: [LÖVE](https://love2d.org) 11.5
- Librerías: [HUMP](https://github.com/vrld/hump) (class, camera), [STI](https://github.com/karai17/Simple-Tiled-Implementation) y [bump.lua](https://github.com/kikito/bump.lua)
- Fuente: Press Start 2P
- Marco teórico: Katie Salen y Eric Zimmerman, *Rules of Play: Game Design Fundamentals*, MIT Press, 2004
- Arte, música y textos: Dibujos hechos en papel, despues en libresprite y Tiled, música sintetizada y grabada en Ardour y plugins gratuitos y/o de código abierto. Textos propios, dibujos propios y música y sonidos caseros. Todo caserito.