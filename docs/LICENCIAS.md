# Licencias y procedencia

Estado al 8 de noviembre de 2026. Este documento resume lo que consta en el repositorio y en el expediente de publicación. No asigna licencias ni sustituye las de terceros.

## Código y proyecto

- El repositorio **no declara una licencia de código abierto**. El proyecto original (2025) es de Carlos Adrián Hernández Torres. Gabriel Hurtado Avilés continúa el proyecto con el permiso verbal del autor, como se indica en [AUTHORS.md](../AUTHORS.md).
- Las aportaciones de los alumnos llegan mediante Pull Requests y se acreditan en el [README](../README.md) y en el historial de Git.

## Recursos

- La procedencia y las condiciones de música, sonidos, fotografías, gráficos y video se registran en el expediente local de publicación, que no se versiona. Según [AUTHORS.md](../AUTHORS.md), el 23 de octubre de 2026 el responsable confirmó que disponen de creaciones propias con permiso para distribuirlas en Google Play. Las autorizaciones concretas se revisan archivo por archivo.
- Para la versión 0.1.1, el propietario confirmó el permiso de distribución de los nuevos recursos del Intruso: `sounds/snd_IntrusoJS`, `sprites/spr_Intruso`, `sprites/spr_IntrusoJS` y `sprites/spr_IntrusoGO`.
- El ícono Android de pixel art rojo lo eligió Gabriel Hurtado Avilés el 24 de octubre de 2026 entre propuestas generadas con IA a partir del ícono original. No cambia los créditos del juego original.

### Inventario de procedencia para distribución

| Recursos | Procedencia o permiso documentado | Atribución y evidencia |
|---|---|---|
| Música de menú, oficina y créditos, y sonidos del juego original | El propietario confirmó el permiso de distribución de los archivos enumerados en el inventario de publicación. | Expediente de publicación, `inventario_recursos.md`. Falta confirmar la autoría individual y las condiciones de cada pista. |
| `sounds/snd_IntrusoJS`, `sprites/spr_Intruso*` | Recursos de la Noche 2 con permiso de distribución confirmado por el propietario. | Créditos de la Noche 2 en el README e historial del PR #4. |
| Sprites originales de oficina, cámaras, personajes, menú e interfaz | El repositorio original identifica al autor del proyecto. Falta documentar la procedencia individual de las fotografías y composiciones. | Conservar los créditos del autor original. Ver `AUTHORS.md` e `inventario_recursos.md` del expediente. |
| `datafiles/vd_PSJS1.mp4` | Video del proyecto original. Falta documentar el origen y permiso específicos de la imagen y el audio. | Seguimiento en `inventario_recursos.md` del expediente. |
| `fonts/fnt_Privacidad` | El recurso de GameMaker declara Arial. Las condiciones aplicables a los glifos compilados están pendientes de documentar. | `fonts/fnt_Privacidad/fnt_Privacidad.yy`. |
| `options/android/icons*` | Variante pixel art seleccionada por el propietario a partir del ícono original. | `AUTHORS.md` y materiales de la ficha en el expediente. |
| Noche 3, imágenes: `sprites/spr_Operadora_*`, `sprites/spr_Asomado` | Generadas con IA (Google Flow, modelo Nano Banana Pro) por Miguel Ángel Rodríguez Candelario en noviembre de 2026 y montadas sobre las fotografías de las cámaras del juego con Python (Pillow). El texto de `spr_Operadora_GO` usa la fuente Press Start 2P (SIL Open Font License 1.1, Copyright 2012 The Press Start 2P Project Authors), dibujada dentro de la imagen. | Pull Request de la Noche 3. |
| Noche 3, voces: `sounds/snd_Llamada_*`, `sounds/snd_Op_*` | Generadas con edge-tts (voces neuronales de Microsoft `es-MX-JorgeNeural` y `en-US-AvaMultilingualNeural`) y procesadas con ffmpeg. Microsoft no publica condiciones de uso específicas para este servicio gratuito; el propietario confirmó el 11 de diciembre de 2026 su aprobación para distribuirlas en Google Play. | Textos y ajustes en [noche3/guion-de-audios.md](noche3/guion-de-audios.md). |
| Noche 3, sonidos sin voz: `sounds/snd_Telefono_*`, `sounds/snd_Aturdido`, `sounds/snd_Operadora_pasos`, `sounds/snd_Respiracion`, `sounds/snd_Operadora_grito` | Sintetizados con ffmpeg, sin bancos de sonido. Creación propia. | [noche3/guion-de-audios.md](noche3/guion-de-audios.md). |
| Oficina de noche: `sprites/spr_Culturales1`, `sprites/spr_CPuerta`, `sprites/spr_PMO1`, `sprites/spr_CLaser1`, `sprites/spr_CLOn`, `sprites/spr_CLOff`, `sprites/spr_MonitorMarco`, `sprites/spr_TerminalCRT`, `sprites/spr_TerminalFont` | Edición con IA (Google Flow, modelo Nano Banana Pro) de la fotografía original de la oficina, hecha por Miguel Ángel Rodríguez Candelario en noviembre de 2026. Los rayos del láser y el efecto de pantalla se dibujaron por código (Python con Pillow) y Prismoso en la puerta es el sprite original oscurecido. Al unirse con la Noche 3, los tres cuadros de `sprites/spr_Operadora_puerta` se oscurecieron con el mismo tinte (R 0,727; G 0,819; B 0,916) para la oficina de noche. `spr_TerminalFont` contiene los caracteres de la fuente Press Start 2P (SIL Open Font License 1.1, Copyright 2012 The Press Start 2P Project Authors). El propietario confirmó el 11 de diciembre de 2026 su aprobación para distribuirlos en Google Play. | Pull Request de la oficina de noche. Conservar los créditos de la fotografía original. |
| Noche 4, imágenes: `sprites/spr_GeneralTeclaCaja`, `sprites/spr_GeneralTeclaScreamer`, `sprites/spr_TeclaAlucinacion` | Retratos del General Tecla hechos con ayuda de IA por Alexis177 en diciembre de 2026, según el PR #14. El PR no indica la herramienta ni la fotografía de partida. El propietario confirmó el 11 de diciembre de 2026 su aprobación para distribuirlos en Google Play. | Pull Request de la Noche 4 (#14). |
| Noche 4, sonidos: `sounds/snd_CajaAlerta`, `sounds/snd_CajaMelodia`, `sounds/snd_GeneralTeclaGrito` | El PR no declara su origen. Son WAV mono de 48 kHz y 16 bits con cabecera mínima y duraciones exactas de 0,8, 4,0 y 1,4 s; el análisis de forma de onda muestra tonos con afinación exacta y caída exponencial y un ruido con barrido lineal (de ~560 a 400 Hz), consistentes con generación por código. El propietario los revisó el 11 de diciembre de 2026 y aprobó conservarlos. | Pull Request de la Noche 4 (#14) y confirmación del propietario (11 dic 2026). |

## Motor

El juego se crea con GameMaker (YoYo Games). Los ejecutables generados incluyen el runtime de GameMaker y se rigen por sus términos de uso.

## Antes de agregar recursos

Incluye en el PR el origen de cada recurso nuevo (autor, enlace o declaración de creación propia) y la licencia o permiso que autoriza distribuirlo en Google Play.
