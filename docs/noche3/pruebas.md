# Pruebas de la Noche 3 — La Operadora

Pruebas manuales ejecutadas el 29 de noviembre de 2026 sobre la rama `feature/night-3-operator`.

## Entorno y validación

- **Equipo**: Windows, GameMaker LTS 2026.0.0.16 (destino Windows VM).
- **Teléfono (Android)**: no ejecutado en esta corrida (solo Windows).
- **Validación estática**: `python tools/validate_project.py` aprobó `324` recursos sin errores.
- **Condiciones de prueba**:
  - Para verificar el aturdimiento se usó temporalmente `ATURDIMIENTO_PRUEBA = true` (disparo cada 10 s) y se regresó a `false` (45–90 s) antes del commit.
  - Para aislar los casos del ciclo del teléfono (casos 5 a 11) sin interrupción de Prismoso ni el Intruso se activó temporalmente `TELEFONO_PRUEBA = true` y se comentó la creación de `obj_Intruso` en local; ambos cambios se revirtieron antes de subir.
  - El flujo de Noche 1, Noche 2, Noche 3 y victoria se probó con el juego normal usando `Ctrl+Shift+N` para completar noches.

## Matriz de pruebas

| # | Caso | Pasos | Resultado esperado | Resultado obtenido | Equipo | Evidencia |
|---|---|---|---|---|---|---|
| 1 | Continuar después de ganar Noche 2 | Completar Noche 1 y Noche 2 (`Ctrl+Shift+N`), verificar regreso al menú principal y pulsar `Continuar` | Al ganar Noche 2 regresa al menú (sin agradecimientos) y `Continuar` abre Noche 3 con la Operadora, el Intruso y las llamadas de inicio | Cumplido: tras ganar Noche 1 y Noche 2 regresó al menú; `Continuar` abrió Noche 3 con grabación del guardia, llamada de la Operadora y la Operadora visible en cámara | Windows (sin prueba en Android) | Sin captura adjunta |
| 2 | Ganar Noche 3 | En Noche 3, completar la noche (`Ctrl+Shift+N`) y tocar la pantalla en agradecimientos | Muestra la pantalla de agradecimientos y regresa al menú; `Continuar` mantiene Noche 3 como máximo | Cumplido: mostró agradecimientos (título, versión, autores y toque para continuar), regresó al menú y `Continuar` volvió a abrir Noche 3 | Windows (sin prueba en Android) | Sin captura adjunta |
| 3 | Aturdimiento | En Noche 3, esperar el disparo de `obj_Aturdimiento`, observar `spr_Asomado` y sonido `snd_Aturdido`, e intentar abrir cámaras durante 3 s | Aparece 1 de 3 variantes de `spr_Asomado` alineada al borde durante 0.5 s con temblor y `snd_Aturdido`; las cámaras no abren durante 3 s y después vuelven a abrir normal | Cumplido: se verificaron las 3 variantes alineadas a los bordes con temblor y `snd_Aturdido`; las cámaras quedaron bloqueadas 3 s y luego abrieron normal | Windows (sin prueba en Android) | Sin captura adjunta |
| 4 | Cortar llamadas de inicio | En Noche 1, tocar el teléfono durante la grabación del guardia. En Noche 3, tocarlo en la grabación del guardia y en la llamada inicial de la Operadora | En Noche 1 corta el audio y no vuelve a sonar. En Noche 3 corta la del guardia (pasa al timbre de la Operadora) y al tocar durante la Operadora cuelga e inicia el ciclo normal | Cumplido en Noche 1 y Noche 3 | Windows (sin prueba en Android) | Sin captura adjunta |
| 5 | Contestar sin faltas (0 faltas) | En Noche 3, tras iniciar el ciclo normal, tocar el teléfono dentro de los 5 s del primer timbre | La Operadora dice una frase de 0 faltas y permanece en CAM 13 | Cumplido: dijo su frase y permaneció en CAM 13 | Windows (sin prueba en Android) | Sin captura adjunta |
| 6 | No contestar 1 vez | Dejar pasar 5 s sin tocar el teléfono durante el timbre | El timbre se detiene sin voz, suenan pasos, la Operadora avanza a CAM 11 y la pantalla del teléfono muestra `1 llamada perdida` | Cumplido: se escucharon pasos, la pantalla mostró `1 llamada perdida` y la Operadora apareció en CAM 11 | Windows (sin prueba en Android) | Sin captura adjunta |
| 7 | Contestar con 1 falta | Con `1 llamada perdida` activa, tocar el teléfono dentro de los 5 s del siguiente timbre | La Operadora dice una frase referente a seguir contestando las llamadas y no avanza | Cumplido: dijo la frase correspondiente sin avanzar de zona | Windows (sin prueba en Android) | Sin captura adjunta |
| 8 | No contestar 2 veces | Dejar pasar 5 s sin tocar el teléfono por segunda ocasión | Suenan pasos, la Operadora avanza a la puerta de la oficina y la pantalla muestra `2 llamadas perdidas` | Cumplido: la Operadora apareció en la puerta y la pantalla mostró `2 llamadas perdidas` | Windows (sin prueba en Android) | Sin captura adjunta |
| 9 | Contestar con 2 faltas | Con `2 llamadas perdidas` activas, tocar el teléfono dentro de los 5 s del siguiente timbre | La Operadora dice una frase de 2 faltas y no lanza el susto | Cumplido: respondió sin lanzar susto ni avanzar | Windows (sin prueba en Android) | Sin captura adjunta |
| 10 | No contestar 3 veces | Dejar pasar 5 s sin tocar el teléfono por tercera ocasión | El teléfono se contesta solo, dice la frase final y lanza el susto (`obj_OperadoraJS`) seguido del Game Over de la Operadora | Cumplido: dijo la frase final, lanzó el susto y mostró el Game Over (*"¡La Operadora te colgó!"*) | Windows (sin prueba en Android) | Sin captura adjunta |
| 11 | Pausa con el teléfono sonando | Pausar (`P` o `ESC`) mientras suena el teléfono y luego reanudar | El audio del teléfono se pausa y al reanudar continúa desde donde se quedó | Cumplido: al pausar se detuvo el sonido y al reanudar continuó desde el mismo punto | Windows (sin prueba en Android) | Sin captura adjunta |
| 12 | Apagón (`EnergyBlackout`) | Agotar la batería hasta 0 % durante Noche 3 | La pantalla entra en apagón, el teléfono se calla sin sumar faltas, el aturdimiento no aparece y corre la secuencia normal de apagón con Prismoso | Cumplido: pantalla negra, el teléfono se calló, el aturdimiento no se disparó y entró la secuencia normal de Prismoso | Windows (sin prueba en Android) | Sin captura adjunta |

## Hallazgos observados

- **Advertencia en consola de `obj_Telefono`**: durante la ejecución en Windows, la consola del Runner mostró:
  `Warning! - gml_Script_anon@586@gml_Object_obj_Telefono_Step_0(16) : Error: Index did not map to an existing sound instance`.
  No detuvo ni afectó la partida; ocurre al consultar `audio_is_paused(_s)` en `obj_Telefono/Step_0.gml` sobre una instancia de audio que ya terminó.
- **Alcance**: estas comprobaciones cubren ejecución manual en Windows VM; la validación física en teléfono Android (compilación APK, toque táctil en teléfono/cámaras y escalado en pantalla ancha) no formó parte de esta corrida.
