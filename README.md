# BETADCIU De Blantados — Colección completa

Recopilación de las canciones de **BETADCIU** (Friday Night Funkin') lista para jugar en Windows, en dos partes que se abren desde un mismo lanzador.

> Proyecto de fans. BETADCIU y sus canciones son obra de Blantados y de todos los autores de los mods originales. Este repositorio solo los reúne y los adapta para que funcionen juntos.

## Qué incluye

| Carpeta | Qué es |
|---|---|
| `Primera Parte/` | **BETADCIU Engine Reworked 1.2.0** con los packs de canciones: Legacy, Classic, Crimson Manuscript, SpookEdd y Victory. |
| `Segunda Parte/` | El juego original de la **Update 11.6** (otro motor, con su propio `.exe`). |
| `BETADCIU_Lanzador.bat` | Menú para abrir la Primera o la Segunda Parte. |

Las canciones que estaban en los dos juegos se quitaron de la Primera Parte: se juegan solo en la Segunda Parte, con su motor original. Así cada canción está una sola vez y no hay repetidas.

## Por qué está hecho así

Se intentó juntar todo en un solo `.exe`, pero no se pudo:

- La Update 11.6 usa un motor distinto (tipo Kade), con personajes y escenarios escritos dentro de su `.exe`. No se tiene su código fuente, así que no se puede fusionar con el Reworked.
- El lanzador permite elegir cuál abrir sin buscar los `.exe` a mano.

## Cómo descargarlo

Necesitas **Windows** y **Git** (git-scm.com). El repositorio es grande (varios GB) y usa **Git LFS**, que ya viene incluido con Git para Windows.

```
git lfs install
git clone https://github.com/Tadand-64/BETADCIU_De_Blantados.git
```

Tarda varios minutos. También puedes usar el botón verde **Code → Download ZIP**, pero es más lento y menos fiable con archivos grandes.

## Cómo ejecutarlo

1. Entra a la carpeta descargada y haz doble clic en **`BETADCIU_Lanzador.bat`**.
   - Si Windows muestra un aviso azul de SmartScreen: *Más información → Ejecutar de todas formas*.
2. La primera vez se abren dos ventanas para elegir los `.exe`:
   - Primera parte: `Primera Parte\BETADCIU.exe`
   - Segunda parte: `Segunda Parte\BETADCIU.exe`

   Las rutas se guardan en `rutas_betadciu.txt` (solo en tu equipo, no se sube a GitHub).
3. En el menú elige:
   - `1` → Primera parte (Engine Reworked)
   - `2` → Segunda parte (Update 11.6)
   - `C` → cambiar las rutas
   - `S` → salir

También puedes abrir cualquiera de los dos `BETADCIU.exe` directamente, sin el lanzador.

## Dónde están las canciones (Primera Parte)

En **Freeplay** hay tres pestañas: **FREEPLAY**, **BETADCIU** y **BONUS**.

- Solo se puede elegir la dificultad **Hard**.
- Las canciones del juego original de FNF (Tutorial, Bopeebo, Eggnog, las de Pico, etc.) están ocultas en Freeplay, para que solo aparezcan las de BETADCIU.
- **Beathoven**, **Fading Senpai** y **Resketch** están en la pestaña **BONUS**.

## Ajustes y arreglos que se hicieron

**Menú y Freeplay**
- Se agregaron los iconos que faltaban en Freeplay (Beathoven, Expurgation, Fading Senpai, Dead Pixel, Monika, Possession, Takeover, Roots, Sorrow, Split Ex, Reactor y otros).
- Solo dificultad Hard y canciones del juego original ocultas (ver arriba).
- **Menú de Botplay:** al empezar una canción aparece un menú para jugar normal o con Botplay (script global en `mods/scripts/botplay_prompt.lua`).
  - `↑/↓` o `W/S`: cambiar opción
  - `B`: activar Botplay
  - `Enter`: confirmar
  - `Esc`: salir de la canción

**Canciones**
- **Dead Pixel:** icono nuevo de Colt y personajes acomodados como en *Roses* (tamaño, posición y cámara).
- **Beathoven:** escenario de Kapi rehecho (fondo y plataforma), flechas con la skin de Kapi, Kapi a la altura de Boyfriend y sin moverse al cantar.
- **Ergh:** se corrigieron errores del script (`Invalid access to field get` y `bfXOffset`) y se agregó el personaje que faltaba al final.
- **Fading Senpai:** escenario nuevo, icono de Senpai y Senpai se desvanece mientras canta su última nota larga.
- **Resketch:** escenario sin cortinas ni luces (como en el video original), Pico mirando hacia Boyfriend, poses de canto normales (antes mostraba la pose de fallo) y personajes acomodados sobre el piso.
- **Confronting Yourself:** se corrigió que el segundo personaje no cantaba.
- **Guns:**
  - Pico (en las bocinas) vuelve a su pose normal y baila al ritmo.
  - Cuando canta Ruv, la cámara tiembla un poco y Girlfriend hace su animación de miedo. No se activa cuando canta Sky.
- Se corrigió un cierre del juego causado por una canción "tutorial" mal puesta en la semana *Victory Betadciu*.

**Segunda Parte (Update 11.6)**
- En las 102 canciones BETADCIU, las dificultades **Easy** y **Normal** ahora juegan el mismo chart que **Hard**. Antes algunas se cerraban por falta del chart y otras cargaban una versión vieja con otros personajes y escenario (por ejemplo *Spectral-Spat*). Las canciones del juego original de FNF conservan sus dificultades.

## Problemas conocidos

- Todos estos arreglos se hicieron sin poder probar el juego en la máquina donde se escribieron: se revisaron con capturas, diagnósticos en pantalla y mensajes de error de quien juega. Es posible que queden detalles por pulir.
- **Ergh:** el personaje de Homura no existe en ningún pack, así que en su lugar aparece **Madoka** como relleno. La transición del corazón usa un shader del motor antiguo y puede no verse.
- **Fading Senpai:** su escenario original no estaba en los archivos; se armó con el fondo de Garcello.
- **Resketch** y **Beathoven:** las posiciones de personajes y escenario se ajustaron a ojo comparando con el video, y pueden quedar unos píxeles desfasados.
- En Guns, la posición y el aspecto de la Girlfriend asustada se calcularon a partir de las imágenes y pueden quedar unos píxeles desfasados.
- **Segunda Parte:** el menú sigue mostrando Easy, Normal y Hard, porque esa lista está dentro del `.exe` (no se tiene su código fuente). Por la misma razón no se puede quitar el mensaje de "Small patch update" del inicio; normalmente solo aparece la primera vez que se abre el juego.
- Windows no distingue mayúsculas de minúsculas: si dos archivos solo se diferencian en eso, se pisan. Ya se corrigió en *Neonight*, pero puede haber más casos.

## Si algo falla

- Si el juego se cierra con un error, haz una captura del mensaje completo. Suele indicar el archivo que falta.
- Los registros del juego se guardan en la carpeta `crash/` y las copias de seguridad en `backups/` (no se suben al repositorio).
- Puedes abrir un *Issue* en este repositorio con la captura.

## Créditos

- **Blantados** y todos los autores de las canciones y mods originales de BETADCIU.
- Código fuente del Reworked: <https://gamejolt.com/games/betadciu/645551>
- Adaptación, unión de packs y arreglos: Tadand-64.
