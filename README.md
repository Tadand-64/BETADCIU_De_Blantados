# BETADCIU De Blantados — Colección completa

Recopilación de las canciones de **BETADCIU** (Friday Night Funkin') lista para jugar en Windows, en dos partes que se abren desde un mismo lanzador.

> Proyecto de fans. BETADCIU y sus canciones son obra de Blantados y de todos los autores de los mods originales. Este repositorio solo los reúne y los adapta para que funcionen juntos.

## Qué incluye

| Carpeta | Qué es |
|---|---|
| `Primera Parte/` | **BETADCIU Engine Reworked 1.2.0** con todos los packs de canciones: Legacy, Classic, Crimson Manuscript, SpookEdd, Victory y el pack **Update 11.6** (72 canciones llevadas a este motor). |
| `Segunda Parte/` | El juego original de la **Update 11.6** (otro motor, con su propio `.exe`). |
| `BETADCIU_Lanzador.bat` | Menú para abrir la Primera o la Segunda Parte. |

## Por qué está hecho así

Se intentó juntar todo en un solo `.exe`, pero no se pudo:

- La Update 11.6 usa un motor distinto (tipo Kade), con personajes y escenarios escritos dentro de su `.exe`. No se tiene su código fuente, así que no se puede fusionar con el Reworked.
- Por eso las **canciones de la Update 11.6 se copiaron como un pack** dentro del Reworked (`mods/BETADCIU Update 11.6`), y además se conserva el juego original de la Update 11.6 como Segunda Parte.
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

En **Freeplay** hay tres pestañas: **FREEPLAY**, **BETADCIU** y **BONUS**. Las canciones de la Update 11.6 están repartidas entre esas pestañas, y algunas extras aparecen en Freeplay.

## Ajustes y arreglos que se hicieron

- Se llevaron a Reworked **72 canciones de la Update 11.6**, con sus personajes, escenarios, iconos y gráficos.
- **Monochrome** (Monika y Sayori): se rehizo su mecánica de escribir, su escenario y sus personajes.
- **Confronting Yourself**: se corrigió que el segundo personaje no cantaba.
- **Guns**:
  - Pico (en las bocinas) vuelve a su pose normal y baila al ritmo.
  - Cuando canta Ruv, la cámara tiembla un poco y Girlfriend hace su animación de miedo. No se activa cuando canta Sky.
- Se corrigió un cierre del juego causado por una canción "tutorial" mal puesta en la semana *Victory Betadciu*.
- Se corrigieron nombres de charts con espacios en *Bopeebo Rumble*, *My Sweets* y *Scary Swings*.
- **Menú de Botplay:** al empezar una canción aparece un menú para jugar normal o con Botplay (script global en `mods/scripts/botplay_prompt.lua`).
  - `↑/↓` o `W/S`: cambiar opción
  - `B`: activar Botplay
  - `Enter`: confirmar
  - `Esc`: salir de la canción

## Problemas conocidos

- Todos estos arreglos se hicieron sin poder probar el juego en la máquina donde se escribieron: se revisaron con capturas y mensajes de error de quien juega. Es posible que queden detalles por pulir.
- En Guns, la posición y el aspecto de la Girlfriend asustada se calcularon a partir de las imágenes y pueden quedar unos píxeles desfasados.
- Windows no distingue mayúsculas de minúsculas: si dos archivos solo se diferencian en eso, se pisan. Ya se corrigió en *Neonight*, pero puede haber más casos.

## Si algo falla

- Si el juego se cierra con un error, haz una captura del mensaje completo. Suele indicar el archivo que falta.
- Los registros del juego se guardan en la carpeta `crash/` y las copias de seguridad en `backups/` (no se suben al repositorio).
- Puedes abrir un *Issue* en este repositorio con la captura.

## Créditos

- **Blantados** y todos los autores de las canciones y mods originales de BETADCIU.
- Código fuente del Reworked: <https://gamejolt.com/games/betadciu/645551>
- Adaptación, unión de packs y arreglos: Tadand-64.
