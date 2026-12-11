# QA del PR #14: Noche 4 con el General Tecla y la caja de música trasera

Fecha: 10 de diciembre de 2026.

Código probado: `e4d190c`, en la rama `docs/agents-pr12-codigo-1014`, la del PR #20. `40d00f0` une la cabeza del PR #14 (`560cbdc`, de Alexis177, con base en `2fa280c`) con main (`5f0afd3`, tras los PR #15, #13, #16, #12 y #11) sin reescribir sus 9 commits. Otros tres commits ajustan la integración (`8e3630d`, `6c5bee2` y `e4d190c`). El PR agrega una Noche 4 independiente, que se abre desde la entrada «Noche 4» del menú (`obj_Extras`). La lleva `obj_CajaMusical`: una tarjeta inicial, el botón «Voltear atrás» con la vista trasera y una caja de música a la que hay que dar cuerda, alucinaciones breves y un susto propio del General Tecla cuando la caja llega a 0 %.

Game tree SHA-256: `1dc30f02d252df97a99d55483f8096e9dbdaeb237a94ca5fe5e03ae421bbe377`

## Correcciones hechas durante esta revisión

- Unión con main (`40d00f0`):
  - `obj_GeneralTeclaJS`: se queda el susto del General Tecla de main (PR #15). El del PR #14 pasa a `obj_GeneralTeclaJS4`, con `global.JSBy = 5`, porque el 4 es la Operadora (PR #12).
  - `obj_GOManager`: el caso 5 crea `obj_GeneralTeclaJS4`, muestra su pantalla de Game Over y vuelve al menú con la alarma 2, como en el PR.
  - `obj_Extras`: la auditoría (PR #10, dentro del squash del #15) había retirado el marcador deshabilitado de Extras. Se restaura con los eventos del PR y su instancia del menú, en y 500, sin sprite.
  - `obj_ButtonDown` conserva la guarda del aturdimiento (Noche 3) y añade la de la vista trasera. `obj_CLaserButton` es la palanca del PR #11 con la guarda de la vista trasera.
  - `Culturales1`: el Intruso desde la Noche 2, la Noche 3 y la Noche 4.
  - `obj_Opciones`: los grupos de volumen incluyen los sonidos de los dos lados.
  - `.yyp`: los nueve recursos del PR, en el orden de GameMaker y sin la entrada repetida de `obj_GeneralTeclaJS`.
- `8e3630d`: en la Noche 4, `obj_GeneralTecla` (la caja de CAM 17, PR #15) se destruye al crearse, para que no haya dos cajas con el mismo personaje. CAM 17 muestra la mesa vacía (`spr_Cam17L`).
- `6c5bee2`: el monitor del PR #11 (`obj_MonitorTerminal`) ignora los toques con la vista trasera abierta. Usa la misma guarda que el PR puso en `obj_ButtonDown` y en la palanca. El `obj_ButtonUp` que señalaron las revisiones del PR ya no existe en main.
- `e4d190c`: el atajo F8 queda detrás de `#macro ALUCINACION_PRUEBA false` en `obj_CajaMusical/Create_0`, como `TELEFONO_PRUEBA` y `ATURDIMIENTO_PRUEBA` en la Noche 3. Las apariciones aleatorias no cambian. El README de `docs/evidencias/noche4` lo indica.
- La entrada «Noche 4» queda siempre visible, como en el PR.
- `docs/LICENCIAS.md`: filas para los tres sprites, hechos con ayuda de IA según el PR, y para los tres WAV, cuyo origen no se declara.

## Comportamiento esperado según el código

- Menú: «Noche 4» ocupa x 64–275, y 497–554 de 1280×720, entre Opciones y Salir. Entra a Culturales1 con `global.Noche = 4` y no responde con Privacidad u Opciones abiertos.
- Tarjeta: congela todo con `instance_deactivate_all(true)` hasta tocar «Comenzar turno» (x 445–835, y 475–560).
- «Voltear atrás» (x 940–1210, y 36–118) alterna la vista trasera. Sólo funciona con las cámaras bajadas y sin su animación. Con la vista trasera abierta, la palanca, el monitor y la barra de cámaras no responden.
- Caja:
  - Empieza al 100 % y pierde 1,5 + 0,275 × hora (de 0 a 8) puntos por segundo: unos 67 s de carga a las 10 PM y unos 27 s al final de la noche.
  - «Dar cuerda» sostenido (x 760–1130, y 416–536) suma 24 puntos por segundo.
  - La melodía suena sólo en la vista trasera.
  - Con 25 % o menos: alerta cada 3 a 0,85 s, barra roja, el General Tecla sube desde la caja en la vista trasera y, al frente, el letrero «¡La caja musical se está apagando!».
  - Al 0 %: `global.JSBy = 5` y la sala GameOver. `obj_GeneralTeclaJS4` muestra la cara 1,4 s y luego «GAME OVER» con «General Tecla salió de la caja». A los 403 pasos vuelve al menú.
  - Durante el apagón, el paso y el dibujo de la caja terminan sin hacer nada: la carga no baja.
- Alucinaciones: «TE VEO» durante 0,2 s, la primera entre 13 y 24 s de vista frontal y luego cada 22 a 40 s. El contador sólo corre al frente con las cámaras bajadas.
- Victoria: a las 6 AM no se guarda el progreso (`global.Noche != 4`), y `obj_WinManager` lleva a los agradecimientos y luego al menú.
- Pausa: detiene la melodía y la alerta. El botón de pausa y su capa quedan sobre la vista trasera (`depth = -6000`).
- En el emulador se suman 160 px en x.

## Entorno

### Windows

- Windows 11 Pro 10.0.26300.
- GameMaker LTS: IDE 2026.1.1.34 y runtime 2026.1.1.30. Destino Windows VM, ejecutado con Run desde el IDE, que abrió el proyecto desde el worktree de la rama. Ventana del juego de 1280×720.
- Entrada automatizada con el ayudante de PowerShell y C# de las QA anteriores:
  - esperaba 5 s sin entrada del usuario antes de tomar el foco;
  - enviaba cada clic sólo con el juego en primer plano;
  - nunca envió Esc; la pausa se probó con P.
- Desde las 17:24, las capturas se toman con PrintWindow, que copia sólo el área del juego aunque otra ventana la tape.
- Pasadas del 10 dic:
  - W1a (17:04–17:05): tarjeta, cámaras, alucinación, vista trasera, guardas, cuerda y pausa.
  - W1b (17:24–17:25): la caja llega a 0 % sin dar cuerda. Tres intentos anteriores (17:07, 17:09 y 17:15) se detuvieron porque otra ventana pasó al frente mientras el usuario usaba la PC; no se envió ningún toque fuera del juego. Cuatro capturas del intento de las 17:15 mostraban esa otra ventana y se borraron.
  - W2 (17:26): victoria con Ctrl+Shift+N.
  - R (17:26–17:27): regresión de las Noches 1 y 3.
  - W4 (17:29): «Noche 4» con el panel de privacidad abierto.
  - W3 (17:36): compilación de prueba, con `ALUCINACION_PRUEBA true` sólo en disco y ejecutada con Run. Al terminar se revirtió; el código probado y el APK no la incluyen.
  - W5 (17:57): F8 en la compilación normal.
- `progreso.ini` se respaldó antes de las pruebas. En la pasada R se puso `noche_ganada = 2` para probar la Noche 3, y al final se restauró con el mismo SHA-256 (`6ce0ef2b…6470c0`).
- Las capturas PNG de 1280×720 están en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR14 Noche 4 2026-12-10\capturas`, con índice (`indice.md`) y registro con hora (`registro_windows.txt`).

### Android

- APK local 0.1.16 (código 1016), creado con Construir > Crear ejecutable, con destino Android VM y la configuración Default. El IDE terminó con «SUCCESS: Package Program Complete» a los 42 s.
- El APK se compiló desde `e4d190c` con una sola línea local cambiada, que no se sube y se revirtió al terminar: `option_android_version` pasó de 0.1.10 a 0.1.16. El árbol del APK, calculado como en `tools/validate_qa.py`, es `9994d7342a534d42a540b3d86977ae71920714fd75a3054eab3cf97eb336aba4`.
- Códigos: el 8 de diciembre Play Console mostraba 1010 como el más alto. Del 1011 al 1015 son de los APK locales de los PR #15, #13, #16, #12 y #11. El 1016 queda usado por este APK local, que no se subió a Google Play. La siguiente subida debe usar 1017 o más.
- APK de 58 257 506 bytes, con SHA-256 `25a8aaa15934fa2a2e14e03dffb2ceb9265646bc16547873f3970525467d66f6`.
  - Paquete `ovh.gabrielhuav.fivenightsatescom`, minSdk 24, targetSdk 36, sólo arm64-v8a y un único permiso, `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`.
  - Firma v2 con la llave de carga existente: certificado SHA-256 `590d41b6d23761c0dd8c4e7ee588aa88106f5737d8322eead386f3fa968ab4d3`, el mismo de la 0.1.10.
  - `libyoyo.so` está alineada a 16 KB: sin comprimir en el desplazamiento 2 277 376 del ZIP y con `p_align` 0x4000 en sus tres segmentos `PT_LOAD`.
- Emulador `FiveNightsESCOM_Test`: Android 16 (API 36), pantalla horizontal de 1600×720, con el juego en los 1280×720 centrales. Tenía instalada la 1015 del PR #11.
- La primera pasada (17:53–18:01) instaló la 1016 sobre la 1015 con `adb install -r` («Success», 17:56) y luego se detuvo: el juego arrancó, pero todas las capturas salían negras, incluso el inicio de Android. El emulador llevaba unas 6,5 h encendido, con unos 100 MB libres de 2,5 GB y 900 MB de swap. Se reinició con `adb reboot` a las 18:02 y se borraron esas capturas.
- La segunda (18:05–18:07) se descartó: se dio por visto el menú con la pantalla negra de carga, el toque en «Noche 4» se perdió y los demás cayeron sobre el menú. También se borraron sus capturas.
- Desde entonces, cada toque esperaba a reconocer su pantalla en `screencap`. El menú, la tarjeta y la pausa se comparaban con las capturas de Windows, porque el juego se dibuja igual a 1280×720. La oficina se reconocía por el borde de «Voltear atrás», la vista trasera por un píxel y cada cámara por el verde de su botón.
- Pasadas:
  - A (18:10–18:11): recorrido de la Noche 4. El toque en CAM 17 llegó antes de que aparecieran los botones de las cámaras, así que esa captura se borró y CAM 17 se repitió en C.
  - B (18:11–18:12): con el láser apagado, terminó con el susto de Prismoso.
  - C (18:17–18:19): CAM 17 y la caja hasta 0 % con el láser encendido.
- Según la caída de la carga, el juego corrió en el emulador entre un 25 % y un 65 % de su velocidad. Sus temporizadores cuentan pasos, así que los segundos medidos allí no son tiempo de juego.
- La entrada se envió por `adb` sólo a `emulator-5554`, tras comprobar antes de cada toque el nombre del AVD. Los toques duraban 120 ms (`input swipe`) y los sostenidos usaron `input motionevent`.
- Las capturas PNG de 1600×720 se tomaron con `screencap` y están en la misma carpeta, con `registro_android.txt`. El APK, su verificación y el diff de la compilación están en la carpeta hermana `compilaciones`.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-STRUCT-01 | PASS | Python, `tools/validate_project.py` | Validó 358 recursos (349 de main más los 9 del PR), los eventos, el orden de salas y la ausencia de marcadores de conflicto. |
| QA-STRUCT-02 | PASS | Python, revisión estática | Las referencias `spr_/obj_/snd_` del código nuevo y modificado están registradas. `obj_GeneralTeclaJS` es el de main y el caso 5 de `obj_GOManager` usa `obj_GeneralTeclaJS4`. El PR no usa los recursos retirados por el PR #10, salvo `obj_Extras`, que se restauró. |
| QA-MENU-01 | PASS | Windows VM | «Noche 4» aparece entre Opciones y Salir (W00, W16). El toque en (169, 525) abre la tarjeta de la Noche 4 (W01). |
| QA-MENU-02 | PASS | Windows VM | Con el panel de privacidad abierto, el toque en «Noche 4» no cambió nada (diferencia 0,5 frente a V01; V02). Al cerrar el panel, el menú sigue igual (V03). |
| QA-CARD-01 | PASS | Windows VM | La tarjeta quedó idéntica tras 20 s (W01, W02): el reloj y los enemigos no avanzan. «Comenzar turno» (640, 517) lleva a la oficina con «Voltear atrás» (W03). |
| QA-OFF-01 | PASS | Windows VM | Palanca (740, 172) encendida, con la terminal (W04). El monitor abre las cámaras: el Intruso está en CAM 01 (W05, W07) y sigue ahí a los 21,7 s (X01). |
| QA-CAM17-01 | PASS | Windows VM | En la Noche 4, CAM 17 muestra la mesa vacía, sin la caja ni «DAR CUERDA» (W06). |
| QA-CAM17-02 | PASS | Windows VM | Regresión de la Noche 1: CAM 17 muestra la caja del General Tecla con «DAR CUERDA», que responde al sostenerlo (R02, R03). |
| QA-HALL-01 | PASS | Windows VM | «TE VEO» apareció al frente a los 15,9 s de vista frontal (29,4 s de turno), dentro de los 13–24 s esperados (W08). |
| QA-HALL-02 | N/A | Revisión de código | Con las cámaras arriba la alucinación nunca aparece: `global.CambioCamara` vale 1 desde que se abren las cámaras hasta que se cierran (alarma 1 de `obj_ButtonDown`) o llega el apagón, y la caja reinicia la alucinación si vale 1. Pasa igual en la cabeza del PR (`560cbdc`) y en su base. Con F8 en la compilación de prueba también dio 0 px (Z02). Ver observaciones. |
| QA-REAR-01 | PASS | Windows VM | «Voltear atrás» (1075, 77) abre la vista trasera con la caja y la barra de carga: 59,7 % a los 31,2 s de turno (W09). |
| QA-REAR-02 | PASS | Windows VM | Con la vista trasera abierta, los toques en la palanca (740, 172), el monitor (845, 420) y la barra de cámaras (666, 689) no hicieron nada: la vista siguió igual (W10) y, al volver, el láser seguía encendido y las cámaras cerradas (W13). |
| QA-WIND-01 | PASS | Windows VM | «Dar cuerda» sostenido 3 s muestra «Dando cuerda...» (W11) y sube la carga de 57,5 % a 100 % (W12). Cuatro segundos después, sin cuerda, marcaba 94 %. |
| QA-DRAIN-01 | PASS | Windows VM | Sin dar cuerda, la carga bajó a 49,9 % a los 33,6 s de turno, 30 % a los 46,9 s, 19,9 % a los 53,4 s, 9,8 % a los 60,2 s, 3 % a los 63,9 s y 0 % a los 65,9 s (X10–X57): 1,5 puntos por segundo, lo esperado a las 10 PM. |
| QA-LOW-01 | PASS | Windows VM | Con 19,9 %, la barra es roja y el General Tecla asoma desde la caja (X40); con 9,8 % y 3 % sube más (X50, X57). Al frente se ve «¡La caja musical se está apagando!» (X41). |
| QA-JS-01 | PASS | Windows VM | Al 0 %: la cara del General Tecla de 0 a 1,1 s (X60_susto_01–06), «GAME OVER» con «General Tecla salió de la caja» desde 1,34 s (X60_susto_07 a X71) y el menú 8,0 s después del 0 % (X80). No queda el susto del PR #15. |
| QA-F8-01 | PASS | Windows VM, compilación de prueba | Con `ALUCINACION_PRUEBA true`, F8 al frente muestra «TE VEO» (446 px; Z01). Con las cámaras arriba (Z02) y con la vista trasera (Z03), 0 px. |
| QA-F8-02 | PASS | Windows VM | En la compilación normal, tres F8 al frente no muestran nada (0 px en 30 muestras; Z11). |
| QA-PAUSE-01 | PASS | Windows VM | P abre la pausa al frente (W14) y con la vista trasera (W15). Reanudar sigue la partida y «Salir al menú» lleva al menú (W16). |
| QA-WIN-01 | PASS | Windows VM | Ctrl+Shift+N lleva a las 6 AM (Y02), a la victoria (Y03) y a los agradecimientos (Y04). Un toque a los 12 s vuelve al menú, con «Continuar (Noche 1)» (Y06). |
| QA-SAVE-01 | PASS | Windows VM | Ganar la Noche 4 no cambió `progreso.ini`: el SHA-256 fue el mismo antes y después (`6ce0ef2b…6470c0`). |
| QA-REG-01 | PASS | Windows VM | Noche 1 (Nuevo Juego): sin el botón «Voltear atrás» (0 px blancos; R01), palanca, cámaras y CAM 17 con la caja (R02–R04), pausa (R05) y menú con «Continuar (Noche 3)» tras poner `noche_ganada = 2` (R06). |
| QA-REG-02 | PASS | Windows VM | Noche 3 («Continuar»): sin el botón «Voltear atrás» (0 px; R11), sigue a los 6 s (R12), pausa y menú (R13). |
| QA-BLACKOUT-01 | N/A | Revisión de código | El apagón en la Noche 4 no se probó: haría falta agotar la batería con la caja viva. Según el código, el paso de la caja detiene su audio y termina, y su dibujo termina, así que la carga no baja durante el apagón. |
| QA-AUDIO-01 | N/A | Windows VM | No se midió el audio: la melodía de la vista trasera, la alerta con 25 % o menos y el grito del susto. |
| QA-AND-01 | PASS | Android, `FiveNightsESCOM_Test` | La 0.1.16 (1016) se instaló sobre la 0.1.15 (1015) con `adb install -r` («Success») sin perder datos: el menú muestra v0.1.16, «Continuar (Noche 3)» y «Noche 4» (AND_01). |
| QA-AND-02 | PASS | Android, `FiveNightsESCOM_Test` | «Noche 4» (329, 525) abre la tarjeta, igual a la de Windows (AND_02). «Comenzar turno» (800, 517) lleva a la oficina con «Voltear atrás» y el botón de pausa (AND_03). |
| QA-AND-03 | PASS | Android, `FiveNightsESCOM_Test` | Toque sostenido en el borde derecho: oficina a la derecha. Palanca (900, 172): láser encendido y terminal (AND_04). El monitor (1005, 420) abre las cámaras. CAM 17 (1008, 515), seleccionada: mesa vacía, sin la caja ni «DAR CUERDA» (AND_12). CAM 01, seleccionada (AND_13). |
| QA-AND-04 | PASS | Android, `FiveNightsESCOM_Test` | «Voltear atrás» (1235, 77): vista trasera con la caja al 83 % (AND_06). «Dar cuerda» sostenido 4 s: 100 % (AND_07). «Volver al frente»: la oficina sigue a la derecha con el láser encendido (AND_08). |
| QA-AND-05 | PASS | Android, `FiveNightsESCOM_Test` | El botón de pausa (564, 60) abre «JUEGO EN PAUSA» (AND_09). Reanudar (800, 420): la partida sigue (AND_10). «Salir al Menú» (800, 520): menú (AND_11). |
| QA-AND-06 | PASS | Android, `FiveNightsESCOM_Test` | Con el láser encendido y sin dar cuerda: 49,3 % con la barra verde (AND_30), 19,6 % con la barra roja y el General Tecla asomando (AND_31) y 5,7 % con el General Tecla casi fuera (AND_32). Al 0 %: la cara (AND_33_susto_01), «GAME OVER» con «General Tecla salió de la caja» (AND_33_susto_02–10) y el menú (AND_34). |
| QA-AND-07 | PASS | Android, `FiveNightsESCOM_Test` | Con el láser apagado, Prismoso atacó a los 31 s de turno mientras se miraba la caja, que seguía al 74 % (AND_23_susto_01–06, AND_24). Es lo esperado: la vista trasera comparte la noche y sólo la tarjeta la congela. |

## Límites y observaciones

- No se midió el audio.
- Android se probó sólo en el emulador, no en un teléfono físico. La alineación de 16 KB se comprobó de forma estática, porque el emulador usa páginas de 4 KB.
- **Con las cámaras arriba no hay alucinaciones** (QA-HALL-02). El código del PR prepara una versión para las cámaras (`hallucination_camera`, tamaño 420, ancho 799), pero `global.CambioCamara` vale 1 durante todo el tiempo que las cámaras están arriba. Para activarla habría que comprobar el fin de la animación (`global.CameraUp == 1 && global.blockCam == 0`, por ejemplo) en lugar de `CambioCamara`. No se cambió: queda fuera de los ajustes de esta integración y pide otra QA.
- `docs/LICENCIAS.md` registra los tres sprites como hechos con ayuda de IA, sin herramienta ni foto de partida declaradas, y los tres WAV (mono, 48 kHz, 16 bits, sin metadatos) sin origen. Falta que Alexis177 confirme cómo se hicieron y con qué permiso; la distribución en Google Play depende de la aprobación del propietario.
- La entrada «Noche 4» se ve siempre, aunque no se haya terminado la campaña. Si se prefiere mostrarla sólo con `noche_ganada >= 3`, es un cambio pequeño en `obj_Extras`.
- Ganar la Noche 4 lleva a los mismos agradecimientos que la Noche 3 (Y04).
- El PR no añadió sus recursos a `.resource_order`. El IDE lo hará al guardar.
- `docs/evidencias/noche4` conserva las 8 capturas JPG del PR (unos 800 KB) y su README.
- En Android no se probaron el letrero de carga baja al frente ni la victoria; se probaron en Windows (X41 y Y01–Y06). F8 sólo existe en Windows (`os_type == os_windows`).
- Al terminar, el emulador conserva la 1016 instalada y el menú con «Continuar (Noche 3)».
