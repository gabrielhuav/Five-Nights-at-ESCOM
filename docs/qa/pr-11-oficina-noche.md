# QA del PR #11: oficina de noche, palanca del láser y terminal

Fecha: 10 de diciembre de 2026.

Código probado: `80f8453`, en la rama local `claude/pr11-union-main-26625f`, que se subirá a `feature/night-office`, la rama del PR #11. Une la cabeza del PR (`9433483`) con main sin reescribir su historia: `00c2b86` une main (`4383269`), `9161da7` une la Noche 3 (PR #12, `2daf202`), tres commits ajustan la Noche 3 al arte nocturno y `80f8453` une main (`015dedd`, con el squash del PR #12). El PR, de Miguel Ángel Rodríguez Candelario, cambia por versiones nocturnas la oficina, la puerta, a Prismoso en la puerta y los rayos del láser. Cambia el letrero del láser por una caja de palanca (`obj_CLaserButton` en 1495, 65), agrega la terminal del monitor (`obj_MonitorTerminal`), que abre las cámaras al tocarla, y agrega el parpadeo de la luz (`obj_OfficeLight`, capa `Luz`).

Game tree SHA-256: `34c89efdc07b811e2b72636437eb5dc046c2cf92a63dcec5d62fa0f372942e24`

## Correcciones hechas durante esta revisión

- Unión con main (`00c2b86`), aplicando sólo los cambios del PR respecto a su base, el PR #10 (`95506ff`), que main ya contiene por el squash del #15:
  - `.yyp`: se conserva `rm_MGN1`, de main. `spr_MonitorMarco`, `spr_TerminalCRT` y `spr_TerminalFont`, que el PR había registrado entre las salas, pasan a la sección de sprites, en el orden de GameMaker.
  - `Culturales1`: se conserva la pila de la cámara 1 (PR #13) y se añade la capa `Luz`.
  - `obj_CLaserButton`: queda el evento de toque en GML del PR y se borran `Alarm_0` y `Alarm_1`, que el PR #15 había corregido para no dejar secuencias colgadas. Con el PR ya no hay secuencias ni alarmas. El apagón de `obj_BatCheck` sigue apagando la palanca y los rayos.
- Unión con la Noche 3 (`9161da7`, con main como base): en `docs/LICENCIAS.md` quedan las filas de los dos PR, y en la capa Botones de `Culturales1`, el teléfono y el monitor.
- Ajustes de la Noche 3 al arte nocturno:
  - `1f84ed0`: la foto nocturna trae otro teléfono, con el auricular a la izquierda. `obj_Telefono` pasa de (700, 430) a (545, 360), con `ANCHO` 405 y `ALTO` 300 (x 545–950, y 520–820 de `spr_Culturales1`). La zona termina en y 660 de la sala para no pisar la barra de cámaras; la anterior la invadía en y 664–690.
  - `b9be929`: «1 llamada perdida» y «2 llamadas perdidas» se centran en `x + 202`, `y + 80`, es decir en (747, 600) del sprite, sobre el LCD inclinado del teléfono nocturno, y caben en 150×70. Antes caían en el borde derecho del LCD y en la tira de teclas.
  - `d884d8b`: los tres cuadros de `spr_Operadora_puerta` se oscurecen en su sitio, con factor 0,797 y el tinte de `spr_PMO1` (R 0,727; G 0,819; B 0,916). El alfa no cambia. Con el PR, la oficina es de noche en todas las noches.
- Unión con main tras el squash del #12 (`80f8453`): los conflictos vienen de que los ajustes cambian archivos que añadió el #12, y se resolvieron a favor de esta rama. El árbol no cambia.

## Comportamiento esperado según el código

- Palanca, con batería: cada toque alterna el láser.
  - Encendida: `spr_CLOn`, con luz verde. `snd_Laser` suena en bucle y `global.Laser` y `global.BatLaser` valen 1. Los rayos parpadean 12 pasos y luego brillan detrás de la puerta.
  - Apagada: `spr_CLOff`, con luz roja, sin sonido ni rayos.
  - Sin batería, suena `snd_EmptyButton`.
- Prismoso en la puerta (`PMPos` 20) se va si el láser está encendido. Si no, ataca en el siguiente movimiento, 2,5 s después.
- Terminal: muestra «SEGURIDAD ESCOM NOCHE n», la hora del reloj (de 10:00 PM a 5:00 AM), la energía con barra, el láser y el último movimiento, durante 4 s.
  - Informa de los movimientos de Prismoso (cámaras 1 a 19) y del Intruso.
  - Se apaga con las cámaras arriba, en el apagón y sin batería.
  - Tocarla abre las cámaras como el botón y respeta el aturdimiento de la Noche 3.
- Luz: oscurece la oficina un 12 % y parpadea en ráfagas, más seguidas con una barra de batería o menos.
- Coordenadas en la ventana de 1280×720:
  - Con la oficina a la derecha, la palanca ocupa x 650–829, y 65–279 (centro en 740, 172) y el monitor, x 673–1017, y 275–572.
  - Con la oficina a la izquierda, el teléfono ocupa x 545–950, y 360–660 y su pantalla se centra en (747, 440).
  - En el emulador se suman 160 px en x.

## Entorno

### Windows

- Windows 11 Pro 10.0.26300, pantalla de 2560×1600 al 150 %.
- GameMaker LTS: IDE 2026.1.1.34 y runtime 2026.1.1.30. Destino Windows VM, ejecutado con Run desde el IDE. Ventana del juego de 1280×720 px físicos.
- El IDE abrió el proyecto desde el worktree de la rama. Esta vez no escribió `IDEVersion` ni volvió a guardar archivos: `git status` quedó limpio tras cada ejecución. Las dos veces que cambiaron archivos en disco, el IDE preguntó qué hacer y se eligió «Recargar».
- Entrada automatizada de Windows con un ayudante en PowerShell y C#:
  - Antes de tomar el foco esperaba 5 s sin entrada del usuario.
  - Cada clic se enviaba sólo con el juego en primer plano y su ventana bajo el puntero.
  - Nunca envió Esc; la pausa se probó con P.
- Detección en las capturas:
  - oficina: barra azul de cámaras;
  - HUD: reloj;
  - filas de la terminal;
  - Prismoso en la puerta: cambio frente a una imagen limpia, menos el cambio de una zona de control, para no confundir el parpadeo de la luz;
  - aturdimiento: cambio local frente a cambio global;
  - tableta: botón «CAM 01».
- Pasadas:
  - A (18:19–18:21 del 9 dic): con el láser apagado, Prismoso disparó a los 18 s, mientras se daba cuerda a la caja de música. Las capturas posteriores (A09–A20) muestran el video del susto.
  - A2: hubo tres intentos fallidos el 9 y el 10 dic. Uno perdió el foco porque el usuario usaba la PC, en otro el toque del menú llegó antes de tiempo y en el tercero Prismoso disparó sin ser detectado. El umbral se recalibró simulando el sprite nocturno de Prismoso sobre una captura limpia. La pasada completa fue de 09:23:54 a 09:26:33 del 10 dic.
  - N2: de 09:29:13 a 09:30:29.
  - B, apagón: de 09:31:47 a 09:34:17.
  - T y T2, compilación de prueba: de 09:36:52 a 09:40:42.
- La compilación de prueba puso `#macro TELEFONO_PRUEBA true` en `obj_Telefono/Create_0` y `#macro ATURDIMIENTO_PRUEBA true` en `obj_Aturdimiento/Create_0`, sólo en disco, y se ejecutó con Run. Con ellos, el teléfono suena a los 10 s de espera, el aturdimiento llega cada 10 s, la Noche 3 queda forzada y Prismoso, quieto. Empezando por Nuevo Juego, la caja del General Tecla conserva los 50 s de la Noche 1. Al terminar se revirtieron con `git restore`; el código probado y el APK no los incluyen.
- `progreso.ini` se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256 (`6ce0ef2b…6470c0`).
- Las capturas PNG de 1280×720 están en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR11 Oficina Noche 2026-12-09\capturas`, con índice (`indice.md`) y registro con hora (`registro_windows.txt`).

### Android

- APK local 0.1.15 (código 1015), creado con Construir > Crear ejecutable en GameMaker LTS IDE 2026.1.1.34 y runtime 2026.1.1.30, con destino Android VM y la configuración Default. El IDE terminó con «SUCCESS: Package Program Complete» a los 59 s.
- El APK se compiló desde `80f8453` con una sola línea local cambiada, que no se sube y se revirtió al terminar: `option_android_version` pasó de 0.1.10 a 0.1.15. El árbol del APK, calculado como en `tools/validate_qa.py`, es `edc21f1ec142f2b6711b3b8d757ae424bddddb5f1e01b24abf34ce54498fc9d7`. El cuadro de guardado rechazó la ruta larga, así que el APK se guardó en Descargas y se movió a la carpeta de compilaciones.
- Códigos: el 8 de diciembre Play Console mostraba 1010 como el más alto, según el registro del PR #15. Del 1011 al 1014 ya estaban usados por los APK locales de los PR #15, #13, #16 y #12. El 1015 queda usado por este APK local, que no se subió a Google Play. La siguiente subida debe usar 1016 o más.
- APK de 54 594 878 bytes, con SHA-256 `60337c92aef5455c8230032fcdcffb6fa88eaceebc9d1ddf1692a5fcd0a5748e`.
  - Paquete `ovh.gabrielhuav.fivenightsatescom`, minSdk 24, targetSdk 36, sólo arm64-v8a y un único permiso, `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`.
  - Firma v2 con la llave de carga existente: certificado SHA-256 `590d41b6d23761c0dd8c4e7ee588aa88106f5737d8322eead386f3fa968ab4d3`, el mismo de la 0.1.10.
  - `libyoyo.so` está alineada a 16 KB, tanto su posición en el ZIP (sin comprimir) como el `p_align` de sus tres segmentos `PT_LOAD`.
- Emulador `FiveNightsESCOM_Test`: Android 16 (API 36), pantalla horizontal de 1600×720, con el juego en los 1280×720 centrales. Arrancó desde su instantánea rápida en el inicio de Android, con la 1014 del PR #12 instalada.
- La entrada se envió por `adb` sólo a `emulator-5554`, tras comprobar antes de cada toque el nombre del AVD. Los toques duraban 120 ms (`input swipe`) y los sostenidos usaron `input motionevent`.
- Las capturas PNG de 1600×720 se tomaron con `screencap` (AND_00–AND_25) y están en la misma carpeta, con `registro_android.txt`. El APK y el diff de la compilación están en la carpeta hermana `compilaciones`.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-STRUCT-01 | PASS | Python, `tools/validate_project.py` | Validó 349 recursos, los eventos, el orden de salas y la ausencia de marcadores de conflicto. Ningún recurso del `.yyp` está fuera del orden de GameMaker. |
| QA-STRUCT-02 | PASS | Python, revisión estática | Las referencias `spr_/obj_/snd_/sqn_` del código nuevo y modificado del PR están registradas, y las carpetas padre de los cinco recursos nuevos existen. El PR no usa los recursos retirados por el PR #10. |
| QA-ART-01 | PASS | Python, Pillow y NumPy | Los tres cuadros de `spr_Operadora_puerta` conservan el alfa, y en cada uno la imagen compuesta y la capa son idénticas. La luminancia p90 bajó de 95 a 75–77; la de Prismoso nocturno es 76. |
| QA-OFF-01 | PASS | Windows VM | Nuevo Juego: la oficina de noche se ve a la izquierda, con el teléfono nuevo (A2_02), y a la derecha, con la palanca, el monitor y la puerta (A2_03). No faltan sprites, y en diez entradas a la oficina no hubo errores de ejecución. |
| QA-TERM-01 | PASS | Windows VM | La terminal muestra «SEGURIDAD ESCOM NOCHE 1», «10:00 PM» (como el reloj), energía al 100 %, láser «APAGADO» y movimiento. El texto queda dentro de la pantalla curva y el marco cubre los bordes (A2_03). |
| QA-TERM-02 | PASS | Windows VM | Movimientos de Prismoso: CAM 16 (A2_03), 14 (A2_05), 12 (A2_06b) y 10 antes de la puerta (A2_13). Al echarlo con el láser, CAM 18 (A2_14) y 16 (A2_15). |
| QA-TERM-03 | PASS | Windows VM | La hora avanza con el reloj: «11 PM» y «11:00 PM» (A2_11, A2_12_terminal_15). Con el láser encendido, la energía bajó de 99 % a 59 % en 85 s (A2_12_terminal_05 y 15). |
| QA-TERM-04 | PASS | Windows VM | El clic en el monitor (845, 420) abre las cámaras (A2_07) y el botón de cerrar regresa a la oficina (A2_09d). El monitor se usó además tres veces para dar cuerda (A2_20, N2). |
| QA-LAS-01 | PASS | Windows VM | Palanca (740, 172): parpadeo al encender (A2_04a); luz verde, rayos detrás de la puerta y por su ventanita, «ACTIVO» (A2_04b); apagada, luz roja, sin rayos y «APAGADO» (A2_05). El clic antiguo del láser en (717, 344) ahora cae en el monitor y abre las cámaras (N2_03). |
| QA-LAS-02 | PASS | Windows VM | Con cinco clics rápidos la palanca queda encendida (A2_06a), y con otro, apagada (A2_06b), sin rayos ni sonidos colgados. |
| QA-LAS-03 | PASS | Windows VM | Prismoso apareció de noche en la puerta con el láser apagado, 14,8 s después de llegar a la oficina (A2_13). Al encender el láser se fue antes de 0,8 s y la terminal pasó a CAM 18 (A2_14, A2_15). En la pasada A, con el láser apagado, disparó (A09d). |
| QA-LAS-04 | N/A | Revisión de código | No se comparó el consumo con main. El PR conserva `global.BatLaser = 1` al encender, como antes. Lo observado: de 99 % a 59 % en 85 s con el láser encendido (A2). |
| QA-LAS-05 | PASS | Windows VM | Con el láser y las cámaras encendidos, el apagón llegó a los 114,5 s. La pantalla quedó negra (B10, B11, B12_03s) y los toques en la palanca y el monitor no hicieron nada. A los 4–5 s llegaron el susto de Prismoso y el fin de la partida (B12_06s–B13). Con la pantalla negra no se ven la palanca ni los rayos; según el código, `obj_BatCheck` pone `spr_CLOff` y quita los rayos, y la terminal y la luz dejan de dibujarse. |
| QA-PAUSE-01 | PASS | Windows VM | P abre la pausa (A2_10). Los clics en la palanca y el monitor durante la pausa no hicieron nada: al reanudar, el láser seguía encendido y las cámaras cerradas (A2_10b, A2_11). Al reanudar, la terminal se redibujó con «11:00 PM» (A2_11). |
| QA-N1-01 | PASS | Windows VM | Ctrl+Shift+N en la Noche 1 lleva a las 6 AM (A2_30) y al minijuego del PR #16 (A2_31). Con D sostenida se termina el minijuego y el menú muestra «Continuar (Noche 2)» (A2_32_3, A2_33). |
| QA-N2-01 | PASS | Windows VM | «Continuar (Noche 2)»: la terminal muestra «NOCHE 2» (N2_02). Entre los movimientos de Prismoso, MOVIMIENTO informa de los del Intruso: CAM 02, 03, 05 y 06 (N2_05, N2_06_06, 12 y 17). Ctrl+Shift+N lleva al menú con «Continuar (Noche 3)» (N2_09). |
| QA-N3-01 | PASS | Windows VM, compilación de prueba | Con la oficina a la izquierda se tocó el auricular (570, 500) y luego el teclado (850, 600) para pasar las llamadas de inicio. A los 16,5 s del segundo toque ya había una llamada perdida, lo que sólo pasa si los dos toques avanzaron las llamadas (la del guardia dura 53 s). Durante el timbre, la barra de cámaras (650, 690) abrió las cámaras sin contestar (T05a): se perdió la llamada y la Operadora apareció en CAM 11 (T05b), con CAM 13 vacía (T05c). El auricular contestó el segundo timbre: 6,5 s después seguía «1 llamada perdida» (T07). |
| QA-N3-02 | PASS | Windows VM, compilación de prueba | «1 llamada perdida» (T06, T2_01) y «2 llamadas perdidas» (T08_04, T2_02) se leen centradas dentro del LCD del teléfono nocturno. |
| QA-N3-03 | PASS | Windows VM, compilación de prueba | Con dos llamadas perdidas, la Operadora aparece en la puerta con el tono de noche (T2_03), y el láser no la detiene (T2_05). Se dibuja detrás de la caja de la palanca (ver observaciones). |
| QA-N3-04 | PASS | Windows VM, compilación de prueba | Se detectó el aturdimiento (T03s). El clic inmediato en el monitor no abrió las cámaras (T03a, 1,3 s después). Otro clic, 3,6 s después del aturdimiento, sí las abrió (T03b). |
| QA-N3-05 | PASS | Windows VM, compilación de prueba | La terminal muestra «NOCHE 3» (T02, T2_03). |
| QA-ROOM-01 | PASS | Windows VM | Diez entradas y salidas de la oficina (fin de partida, menú y partida nueva) en tres ejecuciones del juego, una el 9 dic y dos el 10 dic, sin diálogos de error. La salida del IDE sólo registra el cierre forzado del juego al terminar. |
| QA-CAM-01 | PASS | Windows VM | Al cerrar las cámaras abiertas desde el monitor se vuelve a la oficina a la derecha (A2_09c, A2_09d). Durante la animación de cierre se ve el lado izquierdo de la oficina (A2_09b) (ver observaciones). |
| QA-AND-01 | PASS | Android, `FiveNightsESCOM_Test` | La 0.1.15 (1015) se instaló sobre la 0.1.14 (1014) con `adb install -r` («Success») sin perder datos: el menú muestra v0.1.15 y «Continuar (Noche 3)» (AND_01). |
| QA-AND-02 | PASS | Android, `FiveNightsESCOM_Test` | Toque sostenido en el borde derecho (1432, 400): oficina a la derecha (AND_03). Palanca (900, 172): verde, con rayos y «ACTIVO» (AND_04, AND_20). Monitor (1005, 420): cámaras abiertas (AND_05). CAM 17 y cuerda sostenida (AND_06). Cerrar (AND_07). |
| QA-AND-03 | PASS | Android, `FiveNightsESCOM_Test` | La terminal se dibuja bien con la GPU del emulador (AND_03, AND_04, AND_07). Tras HOME y volver, se redibujó sin negro ni basura (AND_21, 3,2 s después de volver). |
| QA-AND-04 | N/A | Android, `FiveNightsESCOM_Test` | El teléfono y la Operadora de la Noche 3 no se probaron en Android. Haría falta la compilación de prueba o una Noche 3 larga: guardia de 53 s, Operadora de 52 s y de 60 a 90 s por timbre, con la caja a 25 s y el Intruso. La zona y el texto usan el mismo Global Tap y el mismo dibujo en coordenadas de sala que en Windows. |
| QA-AND-05 | PASS | Android, `FiveNightsESCOM_Test` | Botón de pausa (564, 60): menú de pausa (AND_23). Reanudar (800, 420): el juego sigue (AND_24). |

## Límites y observaciones

- No se midió el audio.
- Android se probó sólo en el emulador, no en un teléfono físico. La alineación de 16 KB se comprobó de forma estática, porque el emulador usa páginas de 4 KB.
- **La Operadora se dibuja detrás de la caja de la palanca** (T2_03), mientras que Prismoso queda delante (A2_13). La caja le tapa el cuerpo y se le ven la cara y una mano. Pasa porque `obj_Operadora` se mueve a la capa Botones al llegar a la puerta y queda debajo de `obj_CLaserButton`. Si se prefiere verla delante, como a Prismoso, habría que darle una profundidad menor que la de Botones. No se cambió: es una decisión de diseño.
- Al cerrar las cámaras abiertas desde el monitor, con la oficina a la derecha, la animación `sqn_CamDwn` dibuja `spr_Culturales1` en una posición fija. Por eso muestra el lado izquierdo y salta al derecho al terminar (A2_09b, A2_09c). Con la barra de cámaras, que sólo existe con la oficina a la izquierda, no se nota.
- El video del susto de Prismoso (`datafiles/vd_PSJS1.mp4`) sigue mostrando la oficina de día (A09d, B12_06s). El PR lo declara y pide los archivos originales al profesor.
- En la Noche 1, Prismoso avanza cada 2,5 s (`PMIA` 20) y llega a la puerta en unos 15–18 s. Es la lógica de main; el PR no la cambia.
- En Android, la primera vuelta desde HOME dejó la pantalla negra unos 10 s (AND_09, AND_10); la segunda, 3,2 s (AND_21). Al volver, la oficina se desplaza sola a la izquierda mientras no hay un dedo en la pantalla (AND_11, AND_22, AND_24), porque el desplazamiento de main lee la posición del puntero. El PR no cambia ese código; conviene revisarlo en main.
- La luz parpadea en ráfagas cortas que alternan cada 3 pasos (10 Hz a 60 fps) sobre una escena oscura. No se vio ningún problema, pero conviene que el propietario lo valore.
- El PR no añadió sus cinco recursos a `.resource_order`. El IDE lo hará al guardar.
- Quedan sin uso `sqn_CLaserON`, `sqn_CLaserOFF` y, a través de ellas, `spr_CLaser2`–`spr_CLaser13`.
- `docs/LICENCIAS.md` documenta el arte nuevo, la fuente Press Start 2P (SIL OFL 1.1) y el oscurecimiento de `spr_Operadora_puerta`. Queda por decidir si la distribución debe incluir el texto de la OFL.
- Al terminar, el emulador conserva la 1015 instalada y el menú con «Continuar (Noche 3)».
