# QA del PR #12: Noche 3 con la Operadora

Fecha: 9 de diciembre de 2026.

Código probado: `2cd5b0f`, que pasa a ser la cabeza de la rama `feature/night-3-operator` del PR #12. El PR, de Miguel Angel Rodriguez Candelario, Ian Reyna y VictorMoreno-Code, agrega la Noche 3: la Operadora (`obj_Operadora` y `obj_OperadoraJS`), el teléfono del escritorio con llamadas perdidas (`obj_Telefono`), el aturdimiento (`obj_Aturdimiento`), la respiración con batería baja (`obj_Respiracion`), 23 sonidos y sus sprites. Se hizo sobre la rama del PR #10 (`95506ff`), que main ya contiene por el squash del #15. `6f569cd` une main (`4383269`) con la cabeza anterior del PR (`43fbc62`) sin reescribir su historia, y `2cd5b0f` agrega dos correcciones y pone al día dos comentarios.

Game tree SHA-256: `788dca718d43d4273c987ebf56e229f3bb6a6cdbdfea870242bed9bbecf4dbff`

## Correcciones hechas durante esta revisión

- Unión con main (`6f569cd`):
  - `.yyp`: se conserva `rm_MGN1`, de main, y los sonidos y sprites de la Noche 3 quedan en su sección, en el orden de GameMaker.
  - `Culturales1`: el orden de creación conserva las dos instancias nuevas de main, `inst_6989F1AE` y `inst_PilaCamara_Cult1`, y agrega el teléfono, `inst_778D541A`.
  - `obj_GOManager`: en main el caso 3 ya es el del General Tecla. La Operadora pasa al caso 4, también en `obj_Operadora/Other_11` (`global.JSBy = 4`), con el mismo patrón que los demás casos: `obj_OperadoraJS` durante 150 pasos, la secuencia `sqn_PMGO` durante 20 y `spr_Operadora_GO` durante 403, antes de volver al menú.
  - `obj_Continuar`: Continuar abre la noche siguiente a la ganada, hasta la 3. La Noche 2 conserva su intro (`N2_Inicio`) y la 3 abre directamente la oficina. La etiqueta usa la misma variable, así que muestra «Noche 3» después de ganar la 2.
- `2cd5b0f`:
  - `obj_Opciones/Other_12`: los 23 sonidos de la Noche 3 siguen el volumen de efectos de Opciones. Antes sonaban siempre al 100 %.
  - `obj_Telefono`, en `Step_0` y en `suena()` de `Create_0`: ya no consulta `audio_is_paused` sobre sonidos que ya terminaron. Eso daba el aviso «Index did not map to an existing sound instance» anotado en `docs/noche3/pruebas.md`.
  - `obj_WinManager`, `Alarm_0` y `Alarm_4`: comentarios al día, en el código y en el argumento DnD.

## Comportamiento esperado según el código

- Ganar la Noche 1 sigue abriendo el minijuego. Ganar la Noche 2 vuelve al menú sin agradecimientos, con «Continuar (Noche 3)». Los agradecimientos pasan a la Noche 3.
- «Continuar (Noche 3)» abre la oficina (`Culturales1`) con `global.Noche = 3`. El código de la sala crea al Intruso, que está desde la Noche 2, la Operadora y el aturdimiento. Prismoso y el General Tecla siguen activos, como en las otras noches.
- Teléfono (`obj_Telefono`):
  - En la Noche 1 suena la llamada de inicio (69,8 s) y tocar el teléfono la corta.
  - En la Noche 3 suena la grabación del guardia (53,2 s). Al terminar, o al tocar el teléfono, suena un timbre de 3 s y después habla la Operadora (51,9 s). Cada llamada termina cuando termina su sonido. Tocar el teléfono durante el timbre pasa a la Operadora, y durante la Operadora la cuelga.
  - Después empieza el ciclo: espera de 60 a 90 s de juego y timbre durante 5 s. Si se contesta, la Operadora dice una frase según las faltas.
  - Si no se contesta, es una falta: suenan pasos, la Operadora avanza (cámara 13, cámara 11 y puerta de la oficina) y la pantalla del teléfono muestra «1 llamada perdida» o «2 llamadas perdidas».
  - A la tercera falta el teléfono se contesta solo, con un clic, la Operadora dice la frase final y la partida termina con el caso 4.
  - Los toques no cuentan con la tableta abierta ni durante el apagón.
- Aturdimiento: cada 45 a 90 s de juego, salvo mientras suena el teléfono, la Operadora se asoma 0,5 s con `snd_Aturdido`, y la tableta no se puede abrir durante 3 s.
- Los sonidos del teléfono y la respiración se pausan con la pausa. Los 23 sonidos nuevos siguen el volumen de efectos.
- Para las pruebas, `TELEFONO_PRUEBA` y `ATURDIMIENTO_PRUEBA` en `true` hacen que el timbre llegue a los 10 s de espera y el aturdimiento cada 10 s, fuerzan la Noche 3 y dejan quieto a Prismoso. En el código probado los dos valen `false`.

## Entorno

### Windows

- Windows 11 Pro 10.0.26300, pantalla al 150 %.
- GameMaker LTS: IDE 2026.1.1.34 y runtime 2026.1.1.30. Destino Windows VM, ejecutado con Run desde el IDE. Ventana del juego de 1280×720.
- Al abrir el proyecto, el IDE escribió `IDEVersion` 2026.1.1.34 en el `.yyp` y volvió a guardar `.resource_order` y `fnt_Privacidad.yy` con finales de línea LF, sin cambios de contenido. Esos cambios no se suben y se revierten al terminar.
- Entrada automatizada de Windows, enviada sólo con el juego en primer plano. Si había entrada ajena en la PC, el guion esperaba sin ella antes de seguir.
- Audio: pico del medidor de la sesión de audio del juego en Windows (Core Audio), que no depende de las bocinas ni del volumen del sistema. Música al 0 % y efectos al 100 % en Opciones, para medir sólo los efectos. Con el láser encendido, su zumbido en bucle deja un fondo de unos 0,05.
- Detección automática en las capturas de la ventana del juego: la oficina, la tableta, el medidor del General Tecla en la cámara 17, el texto verde menta de la pantalla del teléfono y los tonos de piel del Intruso en la cámara 8.
- Pasadas:
  - Noche 1 (100–105) y Noche 2 (110–114), desde un `progreso.ini` sin progreso.
  - Noche 3, intentos n3a (120, 121) y n3b (120_b, 121_b): se detuvieron al enviar Esc para pausar, porque con computer use activo Esc detiene al agente. La captura posterior a Esc de n3b quedó cortada al detenerse la ejecución y se conserva como `122_noche3_pausa_en_llamada_incompleta`. Al retomar, el juego estaba en el menú (127). Desde entonces la pausa se probó con P.
  - Noche 3, intento n3c (120_c, 121_c, 122_b, 123, 124_cam11, 124_cam13 y 139): el guion dio cuerda a los 18,5 s de juego sin comprobar el medidor, la caja se vació y a los 29,9 s terminó la partida por el General Tecla.
  - Noche 3, pasada n3d (120_d, 121_d, 122_c, 123_b, 124_cam11_b, 124_cam13_b y 130–137), con la cuerda comprobada en el medidor. Los casos de la Noche 3 citan esta pasada.
  - Volumen (150–153) y compilación de prueba (200–239).
- `progreso.ini` se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256.
- Capturas PNG de 1280×720 con índice, registro con hora (`registro_windows.txt`) y registros de audio en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR12 Noche 3 2026-12-09`.

### Compilación de prueba en Windows

- `#macro TELEFONO_PRUEBA true` en `obj_Telefono/Create_0` y `#macro ATURDIMIENTO_PRUEBA true` en `obj_Aturdimiento/Create_0`, cambiados sólo en disco y ejecutados con Run. Después se regresaron a `false`; el código probado y el APK no los incluyen.

### Android

- APK local 0.1.14 (código 1014), creado con Construir > Crear ejecutable en GameMaker LTS IDE 2026.1.1.34 y runtime 2026.1.1.30, destino Android VM con la configuración Default, desde `2cd5b0f`.
- Para compilar se cambiaron dos líneas locales, que no se suben y se revierten al terminar: `option_android_version` pasó de 0.1.10 a 0.1.14 para obtener el código 1014, y el IDE escribió `IDEVersion` 2026.1.1.34 en el `.yyp`. El árbol del APK, calculado como en `tools/validate_qa.py`, es `9c5c8fffa40a0101ac51583cbb95338c6adf8892d1d319d1027967fde8da4ae1`.
- El 8 de diciembre Play Console mostraba 1010 como el código más alto, según el registro del PR #15. Del 1011 al 1013 ya estaban usados por los APK locales de los PR #15, #13 y #16. El 1014 queda usado por este APK local, que no se subió a Google Play. La siguiente subida debe usar 1015 o más.
- APK de 55 321 434 bytes, SHA-256 `09db11572de3ded09fbfeea187f65f23c4b38c0ccaeacbd8c320fbc3ebe51fca`. Paquete `ovh.gabrielhuav.fivenightsatescom`, minSdk 24, targetSdk 36, sólo arm64-v8a y un único permiso, `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. Firma v2 con la llave de carga existente: certificado SHA-256 `590d41b6d23761c0dd8c4e7ee588aa88106f5737d8322eead386f3fa968ab4d3`, el mismo de la 0.1.10. `libyoyo.so` está alineada a 16 KB, tanto su posición en el ZIP como el `p_align` de sus segmentos `PT_LOAD`.
- Emulador `FiveNightsESCOM_Test`: Android 16 (API 36), imagen x86_64 con traducción ARM64, páginas de 4 KB y pantalla horizontal de 1600×720. El juego ocupa los 1280×720 centrales. Tenía instalada la 1013 del PR #16.
- Entrada por `adb`, dirigida sólo a ese emulador; antes de enviar nada se comprobaba el nombre del AVD. Toques de 120 ms con `input swipe`, toques sostenidos con `input motionevent` y Ctrl+Shift+N con `input keycombination -t 600`.
- El audio del emulador no llega a la PC. Su sesión de audio en el dispositivo predeterminado está activa, sin silenciar y al 100 %, pero su medidor marca 0,000 incluso con la música del menú al 100 % y el volumen multimedia de Android al máximo. Dentro de Android, el flujo AAudio del juego (`USAGE_GAME`) está iniciado y sin silenciar, y logcat muestra «Opened audio output stream» con AAudio y «Audio group 0 -> Loaded». Por eso en Android el sonido se comprobó de forma indirecta: las llamadas de inicio terminan cuando termina su sonido, y el momento de la primera llamada perdida muestra si sonaron y si los toques las cortaron.
- Los tiempos de Android son tiempos reales del emulador. El tiempo de juego se estimó con el medidor del General Tecla, que baja 4 % por segundo de juego, y se ajustó con los avances del Intruso, que ocurren cada 10 s de juego desde el inicio de la sala.
- Pasadas:
  - A (300–314): actualización sobre la 1013, Noche 3 terminada con el atajo, agradecimientos y Opciones.
  - B (315–339): pausa táctil. La partida terminó por el General Tecla porque el guion dio la primera cuerda demasiado tarde.
  - C (340–355): noche completa por toque hasta la primera llamada perdida y los agradecimientos.
- Para las mediciones de la pasada B, el volumen multimedia de Android subió de 5 a 15 y volvió a 5 al terminar.
- Capturas PNG de 1600×720 tomadas con `screencap` (300–355), en la misma carpeta, con `registro_android.txt`. El APK, su verificación y el diff de la compilación están en la carpeta hermana `compilaciones`.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-STRUCT-01 | PASS | Python 3.7, `tools/validate_project.py` | Sobre una exportación limpia de `2cd5b0f`, validó 344 recursos, los eventos, el orden de salas y la ausencia de marcadores de conflicto. |
| QA-N1-01 | PASS | Windows VM | Nuevo Juego: en la oficina de la Noche 1 sonó la llamada de inicio (101; nivel máximo 0,408, medio 0,159). Al tocar el teléfono se cortó y no volvió a sonar: 4 s en 0,000 (102). |
| QA-N1-02 | PASS | Windows VM | Ctrl+Shift+N: las 6 AM (103) y, 9,5 s después del atajo, el minijuego del PR #16 (104). Al terminarlo, el menú mostró «Continuar (Noche 2)» (105) y `progreso.ini` guardó `noche_ganada` = 1. |
| QA-N2-01 | PASS | Windows VM | «Continuar (Noche 2)» abrió la intro (111) y la oficina (112). En 5 s no sonó ninguna llamada: nivel medio 0,018, contra 0,16–0,21 de las llamadas, con un pico breve de 0,187 de otro sonido. |
| QA-N2-02 | PASS | Windows VM | Ctrl+Shift+N: las 6 AM y, sin agradecimientos, el menú con «Continuar (Noche 3)» (113, 114). `noche_ganada` = 2. |
| QA-N3-01 | PASS | Windows VM | «Continuar (Noche 3)» abrió directamente la oficina, sin la intro de la Noche 2 (120_d, 121_d), y sonó la grabación del guardia (0,337 / 0,206). |
| QA-N3-02 | PASS | Windows VM | P durante la grabación: «JUEGO EN PAUSA» (122_c) y la llamada en pausa; sólo quedó el zumbido del láser (0,053 / 0,048). Al reanudar con P siguió la grabación (0,491 / 0,173). |
| QA-N3-03 | PASS | Windows VM | Un toque en el teléfono durante la grabación, a los 10,2 s de juego, dio paso al timbre (0,374 / 0,186) y después a la llamada de la Operadora (0,481 / 0,209; 123_b). Dos toques durante la llamada, a los 27,7 y 30,0 s, la colgaron: sólo quedó el zumbido del láser (0,052 / 0,049). |
| QA-N3-04 | PASS | Windows VM | Al empezar, la Operadora se ve en la cámara 13 y la cámara 11 está vacía (124_cam13_b, 124_cam11_b). |
| QA-N3-05 | PASS | Windows VM | Sin contestar, la primera llamada perdida llegó a los 108,4 s de juego, 78,5 s después de colgar a la Operadora; el rango esperado es de 65 a 95 s. El teléfono mostró «1 llamada perdida» (130) y sonaron los pasos (0,712 / 0,263). La Operadora pasó a la cámara 11 y la 13 quedó vacía (134_cam11, 134_cam13). |
| QA-N3-06 | PASS | Windows VM | Los demás enemigos siguen activos y se pueden contener. El láser, encendido desde el inicio, mantuvo lejos a Prismoso. El General Tecla recibió cuerda cada 20 s, aproximadamente, y su medidor pasó de 23–28 % a 99–100 % cada vez. El Intruso retrocedió al mirarlo en la cámara 8 a los 80 y 100 s y volvió a los 90 y 110 s. No terminó la partida en 108 s de juego. |
| QA-N3-07 | PASS | Windows VM | Ctrl+Shift+N en la Noche 3: las 6 AM y los agradecimientos (136_01.5s–11.0s). Tras un clic, el menú mostró «Continuar (Noche 3)» (137) y `noche_ganada` pasó a 3. |
| QA-N3-08 | PASS | Windows VM | El fin de partida del General Tecla sigue en el caso 3. En el intento n3c, sin cuerda, apareció su susto (139_00–02) y después «¡El General Tecla te ha extrangulado!» (139_03–07). |
| QA-VOL-01 | PASS | Windows VM | Con los efectos al 0 % en Opciones (150), la grabación del guardia, el timbre y la llamada de la Operadora quedaron en 0,000 (151). La pausa y «Salir al menú» funcionaron (152). Los efectos volvieron al 100 % (153). |
| QA-TEST-01 | PASS | Windows VM, compilación de prueba | Aturdimiento: a los 10,3 s de juego la Operadora se asomó (203). La tableta no abrió con el primer toque y sí con el segundo, 5,4 s después (205_01). Se repitió dos veces más en la pasada (205_02, 205_03). |
| QA-TEST-02 | PASS | Windows VM, compilación de prueba | Varios toques durante el primer timbre, entre los 17,8 y 20,9 s de juego, lo contestaron: sonó una frase de la Operadora (0,117 / 0,099; 201) y el teléfono siguió sin llamadas perdidas. |
| QA-TEST-03 | PASS | Windows VM, compilación de prueba | Falta 1 a los 38,4 s: «1 llamada perdida» (210) y pasos (0,639 / 0,284). La Operadora pasó a la cámara 11 y la 13 quedó vacía (211_cam11, 211_cam13). |
| QA-TEST-04 | PASS | Windows VM, compilación de prueba | Falta 2 a los 53,4 s, 15 s después de la primera, que son 10 s de espera y 5 s de timbre: «2 llamadas perdidas» (220) y pasos (0,623 / 0,256). La Operadora quedó en la puerta de la oficina, junto al monitor del láser (221_derecha, 221_izquierda), y las dos cámaras vacías (222). |
| QA-TEST-05 | PASS | Windows VM, compilación de prueba | Falta 3 a los 68,4 s: el texto desapareció porque el teléfono se contestó solo (230), y sonaron el clic y la frase final (0,479 / 0,225). A los 75,4 s apareció el susto de la Operadora (235_00.2s, 235_00.9s), la transición (235_01.6s) y «GAME OVER ¡La Operadora te colgó!» con `spr_Operadora_GO` (235_02.6s–07.0s). Después, el menú (235_08.6s, 239). |
| QA-AND-01 | PASS | Android, `FiveNightsESCOM_Test` | La 0.1.14 (1014) se instaló sobre la 1013 con `adb install -r` sin perder datos. Antes, el menú mostraba v0.1.13 y «Continuar (Noche 2)», el máximo de esa versión (300). Después muestra v0.1.14 y «Continuar (Noche 3)», porque el guardado ya tenía la Noche 2 ganada (301). |
| QA-AND-02 | PASS | Android, `FiveNightsESCOM_Test` | «Continuar (Noche 3)»: la oficina apareció 15,4 s después (310). Ctrl+Shift+N mostró las 6 AM (311) y los agradecimientos con «Versión en desarrollo · 0.1.14» (312). Un toque llevó al menú en 2,6 s (313). En Opciones, la música y los efectos estaban al 100 % (314). |
| QA-AND-03 | PASS | Android, `FiveNightsESCOM_Test` | Pasada B. Durante la grabación del guardia, el botón táctil de pausa mostró «JUEGO EN PAUSA» (321) y «Reanudar» volvió a la oficina (322). |
| QA-AND-04 | PASS | Android, `FiveNightsESCOM_Test` | Pasada B. El guion dio la primera cuerda demasiado tarde: la caja se vació, con el «!» rojo junto al reloj (323), y a los 29 s de juego, aproximadamente, terminó la partida por el General Tecla. Su susto (324_android_cam13) coincide con el de Windows (139_02), y después vinieron la transición (324_android_cam11) y el menú (339_00–05). |
| QA-AND-05 | PASS | Android, `FiveNightsESCOM_Test` | Pasada C. Un toque encendió el láser: su cuadro pasó de rojo a verde, y seguía verde hacia los 52 s de juego (344). El General Tecla recibió cuerda 7 veces manteniendo pulsado «DAR CUERDA» en la cámara 17; cada vez el medidor pasó de 32–54 % a 100 % (342). Prismoso no atacó en 127 s de juego. |
| QA-AND-06 | PASS | Android, `FiveNightsESCOM_Test` | Pasada C. Al empezar, la Operadora se ve en la cámara 13 y las cámaras 11 y 8 están vacías (341_cam13, 341_cam11, 343). El Intruso llegó a la cámara 8 (345) y se fue al mirarlo en sus avances de los 80, 100 y 120 s. Hacia los 60 s de juego la tableta no abrió con el primer toque y sí con el segundo; puede ser el bloqueo del aturdimiento, que no se capturó. |
| QA-AND-07 | PASS | Android, `FiveNightsESCOM_Test` | Pasada C. Los toques en el teléfono cortaron las llamadas de inicio, y éstas sonaron en el juego aunque el audio no llegara a la PC. Hubo tres toques a los 37,4, 39,9 y 42,5 s de juego, casi al final de la grabación del guardia, que dura 53,2 s reales y terminaba hacia los 41 s de juego. La primera llamada perdida llegó entre los 112 y 127 s, es decir, entre 65 y 79 s de espera después del tercer toque, más los 5 s del timbre: dentro de los 60–90 s esperados. Si no sonara ninguna llamada, la espera habría empezado a los 3 s y la falta habría llegado a más tardar a los 98 s. Si los toques no hicieran nada, la llamada de la Operadora habría terminado hacia los 75 s y la falta no habría llegado antes de los 140 s. Sólo otras combinaciones en que suena una llamada y la otra no darían el mismo intervalo, y las dos son sonidos en streaming con la misma configuración. |
| QA-AND-08 | PASS | Android, `FiveNightsESCOM_Test` | Pasada C. Con la primera llamada perdida, la pantalla del teléfono mostró «1 llamada perdida» (350). La Operadora pasó a la cámara 11 y la 13 quedó vacía (351_cam11, 351_cam13). |
| QA-AND-09 | PASS | Android, `FiveNightsESCOM_Test` | Pasada C. Ctrl+Shift+N con «1 llamada perdida» en el teléfono (352): las 6 AM (353) y los agradecimientos con «Versión en desarrollo · 0.1.14» (354). Un toque llevó al menú en 2,7 s, con «Continuar (Noche 3)» (355). |
| QA-AND-10 | N/A | Android, `FiveNightsESCOM_Test` | No se midió el volumen de los sonidos en Android. El audio del emulador no llega a la PC: su sesión de audio está activa y sin silenciar, pero en silencio, incluso con la música del menú al 100 % y el volumen multimedia de Android al máximo. Que las llamadas suenan dentro del juego se comprobó por los tiempos (QA-AND-07); el volumen de efectos se comprobó en Windows (QA-VOL-01). |

## Límites y observaciones

- Android se probó sólo en el emulador, no en un teléfono físico. La alineación de 16 KB se comprobó de forma estática, porque el emulador usa páginas de 4 KB.
- En Android no se midió el audio (QA-AND-10). El tiempo de juego de Android es una estimación. Durante la pasada, cada avance del Intruso a partir de los 80 s ajustó el reloj. Antes de eso, la estimación del guion se adelantó 4,8 s, así que después se reconstruyó con la velocidad que dio el medidor del General Tecla en cada tramo. Esa reconstrucción sitúa la salida del Intruso de los 80 s en 80,0 s. Los tiempos de QA-AND-05 a QA-AND-07 vienen de ella, con un margen de alrededor de 1 s.
- Sin probar: contestar con 1 o 2 faltas, las frases de esas faltas, la respiración con batería baja y, en Android, el aturdimiento y contestar un timbre. En Windows, contestar sin faltas se probó con la compilación de prueba (QA-TEST-02).
- La Noche 3 suma cinco amenazas: Prismoso, el Intruso, el General Tecla, la Operadora y el aturdimiento. Los autores del PR la diseñaron y probaron sobre una base sin el General Tecla, cuya caja, de main, ya dura 25 s en la Noche 3. En la pasada C de Android, con el láser encendido desde el inicio y la tableta abierta unos 101 s reales para la cuerda y el Intruso, la batería llegó a 1 barra a los 127 s de juego (350). El láser y la tableta gastan 1 de 14 400 unidades por paso cada uno. Falta que el propietario decida si esa dificultad es la deseada para la Noche 3.
- La secuencia de transición `sqn_PMGO` muestra «¡Fin de la Partida! ¡Prismoso te ha baleado!» durante 20 pasos en todos los fines de partida, antes de la pantalla de cada enemigo (324_android_cam11; en Windows se ve borrosa en 235_01.6s). Ya pasaba en main con el Intruso y el General Tecla; la Operadora sigue el mismo patrón.
- Durante la pausa sigue sonando el zumbido del láser: `snd_Laser` se reproduce en bucle y `obj_pauseManager` no lo pausa. `obj_CLaserButton` y `obj_pauseManager` son iguales que en main.
- Las voces se generaron con edge-tts, que usa las voces neuronales del servicio de lectura en voz alta de Microsoft Edge (`docs/noche3/guion-de-audios.md`). Conviene que el propietario confirme que las condiciones de ese servicio permiten distribuirlas en el juego.
- Los 23 sonidos nuevos vienen de archivos MP3. GameMaker los comprime al compilar; las tres llamadas largas se reproducen en streaming.
- La pantalla de agradecimientos de Windows muestra «Versión en desarrollo 0.1.10.0», que sale de las opciones de Windows y no cambia con este PR.
- La compilación de prueba usó `TELEFONO_PRUEBA` y `ATURDIMIENTO_PRUEBA` en `true` sólo en disco. El código probado tiene los dos en `false`, y ni la pasada n3d ni el APK los usaron.
- Al terminar, el emulador conserva la 1014 instalada y el menú con «Continuar (Noche 3)», y su volumen multimedia vuelve a 5.
- El `progreso.ini` de Windows se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256.
