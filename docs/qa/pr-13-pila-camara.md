# QA del PR #13: pila de batería en las cámaras

Fecha: 8 de diciembre de 2026.

Código probado: `326a115`, que une main (`e4eb1f7`, con el PR #15 y la auditoría del PR #10) en `feature/camera-battery-pickup`. El PR agrega `obj_PilaCamara` y `spr_PilaCamara` y coloca una instancia en `Culturales1`, la oficina que comparten las Noches 1 y 2.

Game tree SHA-256: `a313e7a5c611f6cfe81f646b695bcbf4f60365b1d4d73ad99d2e5bb3273e7754`

## Comportamiento esperado según el código

- La pila aparece hasta 3 veces por noche, en una cámara al azar de la 1 a la 19, entre 45 y 150 s después de empezar la noche o de terminar la aparición anterior.
- Sólo se ve en su cámara, con el monitor abierto, en la posición (80, 158) de la vista.
- Un aviso en verde dice «¡Apareció una batería! Encuéntrala en una de las cámaras.» y «Desaparecerá en N s.». En los últimos 3 s el texto se pone rojo y parpadea.
- Tocarla o hacer clic sobre ella suma 2880 unidades de batería, el valor de una barra, hasta el tope de 14 400. Si nadie la toca, desaparece a los 10 s.
- Durante un apagón no aparece.

## Entorno

### Windows

- Windows 11 Pro 10.0.26300, pantalla al 150 %.
- GameMaker LTS: IDE 2026.1.1.34 y runtime 2026.1.1.30. Destino Windows VM, ejecutado con Run desde el IDE. Ventana del juego de 1280×720.
- Al abrir el proyecto, el IDE escribió `IDEVersion` 2026.1.1.34 en el `.yyp`. También volvió a guardar `.resource_order` y `fnt_Privacidad.yy` con finales de línea LF, sin cambios de contenido. Esos cambios no se suben y se revierten al terminar.
- Entrada automatizada de Windows, enviada sólo con el juego en primer plano y el punto de destino visible. Si había entrada ajena en la PC, el guion esperaba 3 s sin ella antes de seguir.
- Detección automática en las capturas de la ventana del juego:
  - aviso: texto verde o rojo en la parte izquierda de su primera línea, fuera del recuadro DAR CUERDA;
  - pila: píxeles verdes en su zona de dibujo (las cámaras son en escala de grises);
  - barras de la oficina: cuenta de barras blancas del ícono de batería;
  - ícono de batería de las cámaras: brillo de cada una de sus cinco barras. Sólo se usa en cámaras con fondo oscuro detrás del ícono.
- En Noche 1 los tiempos se cuentan desde que apareció la oficina; cuando hubo pausa, se indica cuánto se restó. En Noche 2 son tiempos de juego, sin la pausa, desde el inicio de la sala, acotado a 0,08 s. Los tiempos del aviso se miden desde que el guion lo vio; lo revisaba cada pocas décimas de segundo.
- Capturas PNG de 1280×720 con índice y registro con hora (`registro_windows.txt`) en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR13 Pila Camara 2026-12-08\capturas`.

### Android

- APK local 0.1.12 (código 1012), creado con Construir > Crear ejecutable en GameMaker LTS IDE 2026.1.1.34 y runtime 2026.1.1.30, destino Android VM con la configuración Default.
- Para compilar se cambiaron dos líneas locales, que no se suben y se revierten al terminar. `option_android_version` pasó de 0.1.10 a 0.1.12 para obtener el código 1012, y el IDE escribió `IDEVersion` 2026.1.1.34 en el `.yyp`. El árbol del APK, calculado como en `tools/validate_qa.py`, es `a52479fa6fb8f17dbc00469309191f99c8192acdff630cd0bb99bbfb93addb5c`.
- El 8 de diciembre Play Console mostraba 1010 como el código más alto, según el registro del PR #15, y el 1011 ya estaba usado por el APK local de ese PR. El 1012 queda usado por este APK local, que no se subió a Google Play. La siguiente subida debe usar 1013 o más.
- APK de 47 973 535 bytes, SHA-256 `2d342330ef679c9bbe1ccf7fbd8c53c9d42035fbcdd922e9dd35acfa086c8498`. Paquete `ovh.gabrielhuav.fivenightsatescom`, minSdk 24, targetSdk 36, sólo arm64-v8a y un único permiso, `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. Firma v2 con la llave de carga existente: certificado SHA-256 `590d41b6d23761c0dd8c4e7ee588aa88106f5737d8322eead386f3fa968ab4d3`, el mismo de la 0.1.10. `libyoyo.so` está alineada a 16 KB.
- Emulador `FiveNightsESCOM_Test`: Android 16 (API 36), imagen x86_64 con traducción ARM64, páginas de 4 KB y pantalla horizontal de 1600×720. El juego ocupa los 1280×720 centrales. Arrancó desde su instantánea rápida, con la 1011 del PR #15 instalada.
- Entrada por `adb`, dirigida sólo a ese emulador; antes de enviar nada se comprobaba el nombre del AVD. Toques de 100–120 ms con `input swipe`, toques sostenidos con `input motionevent` y Ctrl+Shift+N con `input keycombination -t 600`.
- Los tiempos de Android son tiempos reales del emulador, no medidas del juego: la lógica cuenta fotogramas y la velocidad del emulador varía (en el PR #15 fue de 0,3 a 0,7 veces la nominal).
- Capturas PNG de 1600×720 tomadas con `screencap` (190–221), en la misma carpeta, con `registro_android.txt`. El APK, su verificación y el diff de la compilación están en la carpeta hermana `compilaciones`.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-STRUCT-01 | PASS | Python 3.7, `tools/validate_project.py` | Validó 303 recursos, los eventos, el orden de salas y la ausencia de marcadores de conflicto. |
| QA-PILA-01 | PASS | Windows VM | En Noche 1 el aviso verde, con «Desaparecerá en 10 s.», apareció a +76,0 s (110). La segunda pila apareció 116 s de juego después de recoger la primera (120). En Noche 2 el aviso se vio a +79,5 s de juego (055, 060). Los tres tiempos caen dentro de la espera de 45 a 150 s. |
| QA-PILA-02 | PASS | Windows VM | La pila se dibuja sólo en su cámara: la primera estaba en la cámara 1 (111) y la 2 no tenía nada (112). La segunda estaba en la 9; las cámaras 1 a 8, revisadas antes, no mostraban verde en esa zona (124). La de Noche 2 estaba en la 7, tras revisar sin verde las cámaras 9 a 19 y 1 a 6 (064). |
| QA-PILA-03 | PASS | Windows VM | En Noche 1, un clic sobre la pila de la cámara 1, 4,4 s de juego después del aviso, quitó la pila y el aviso (113–114). El ícono de batería de la cámara pasó de 4 a 5 barras. En la oficina seguía en 4 barras 2 s después (115), porque la carga quedó apenas sobre el límite de la quinta. El paso de 4 a 3 barras llegó a +124,8 s de juego. Sin recoger la pila, en el intento 3, llegó a +86,0 s; la diferencia, de 38,8 s, concuerda con una barra más. |
| QA-PILA-04 | PASS | Windows VM | La segunda pila de Noche 1, en la cámara 9, no se tocó. El aviso pasó a rojo con «Desaparecerá en 3 s.» 6,8 s después de verse (125). La pila desapareció a los 9,8 s (126) y el aviso a los 10,2 s. |
| QA-PILA-05 | PASS | Windows VM | En Noche 1, P 0,3 s después del aviso mostró «JUEGO EN PAUSA» sin el aviso (116), y seguía así a los 5 s (117). Al reanudar, tras 5,4 s de pausa, el aviso volvió con «Desaparecerá en 10 s.»: la cuenta no avanzó durante la pausa (118). La pila seguía en la cámara 1 y se recogió (QA-PILA-03). |
| QA-PILA-06 | PASS | Windows VM | En Noche 2, P 1,1 s después del aviso lo ocultó (061), y seguía oculto a los 5 s (062). Al reanudar volvió en verde con «Desaparecerá en 8 s.» (063); si la cuenta hubiera seguido durante los 5,4 s de pausa, habría mostrado 3 s o menos. La pila se encontró en la cámara 7 12,5 s después del aviso, 5,4 s de ellos en pausa, con «Desaparecerá en 3 s.» en rojo (064): la cuenta siguió donde se había detenido. |
| QA-PILA-07 | PASS | Windows VM | Noche 2 con Intruso activo. El aviso ya estaba en pantalla mientras se vigilaba a Intruso en la cámara 8 (055, 060). En el tick de 80 s, al estar vigilado, volvió a la cámara 7 (055–056). La pila estaba en esa misma cámara, dibujada junto a él (064). Un clic la quitó junto con el aviso (065). El ícono pasó de 3 barras en la cámara 8, antes de recogerla (060), a 4 en la cámara 17 (067), pese a 9,8 s de juego con láser y monitor encendidos. En el tick de 90 s, sin vigilancia, Intruso avanzó a la cámara 8. |
| QA-PILA-08 | PASS | Windows VM | Recoger o dejar expirar la pila no impide terminar la noche. Ctrl+Shift+N en Noche 1 mostró las 6 AM y volvió al menú (141_00–05). En Noche 2 mostró las 6 AM y la pantalla final «¡Muchas gracias por jugar!» (071_00–04). |
| QA-PILA-09 | N/A | Revisión de código | No se observó el máximo de 3 apariciones: las noches terminaron con el atajo antes de que pudiera salir una tercera pila, Noche 1 a +219,5 s y Noche 2 a +92 s. En `Create_0`, `programarSiguiente` sólo programa otra pila mientras `apariciones < apariciones_max`, que vale 3. |
| QA-PILA-10 | N/A | Revisión de código | No se provocó un apagón, porque la batería nunca llegó a 0. En el código, `Alarm_0` sale sin programar otra pila mientras `global.EnergyBlackout` está activo, y `Draw_64` no dibuja el aviso. |
| QA-AND-01 | PASS | Android, `FiveNightsESCOM_Test` | La 0.1.12 (1012) se instaló sobre la 1011 con `adb install -r` sin perder datos. Antes, el menú mostraba v0.1.11 y «Continuar (Noche 2)» (190); después muestra v0.1.12 y conserva «Continuar (Noche 2)» (191). |
| QA-AND-02 | PASS | Android, `FiveNightsESCOM_Test` | En Noche 1, con el láser encendido (202) y la cuerda de General Tecla dada con un toque sostenido, el aviso verde con «Desaparecerá en 10 s.» apareció 66 s reales después de entrar a la oficina (210). |
| QA-AND-03 | PASS | Android, `FiveNightsESCOM_Test` | La pila estaba en la cámara 6; las cámaras 1 a 5, revisadas antes, no mostraban verde en esa zona. Se encontró con el aviso ya en rojo, «Desaparecerá en 1 s.» (211). Un toque de 100 ms sobre ella la quitó junto con el aviso (212). El ícono de batería de la cámara pasó de 3 a 4 barras (211–212), y la oficina seguía en 4 barras 9 s después, tras dar cuerda (213). |
| QA-AND-04 | PASS | Android, `FiveNightsESCOM_Test` | Ctrl+Shift+N, con `input keycombination -t 600`, mostró las 6 AM (221_00–02) y volvió al menú con «Continuar (Noche 2)» (221_05–07). |

## Límites y observaciones

- No se midió el audio.
- Android se probó sólo en el emulador, no en un teléfono físico, y sólo se probó recoger la pila con un toque. La pausa, la expiración y Noche 2 se probaron en Windows. La alineación de 16 KB se comprobó de forma estática, porque el emulador usa páginas de 4 KB.
- En esta pasada el emulador fue cerca de la velocidad nominal: el aviso bajó de 10 s a 1 s en unos 9 s reales. Ese tiempo fue el que tardó la búsqueda automática en revisar las cámaras 1 a 6. Con ese método, una pila en una cámara posterior habría expirado antes de encontrarla.
- Al terminar, el emulador conserva la 1012 instalada y el menú con «Continuar (Noche 2)», como antes de actualizar.
- Hubo cuatro intentos previos. Sus capturas están en subcarpetas y sólo se citan aquí:
  - Intento 1 (`intento1_interrumpido`): el aviso salió a +89,1 s y la pila se vio en la cámara 7, pero el guion falló al nombrar una captura. General Tecla atacó y volvió el menú.
  - Intento 2 (`intento2_detenido`): se detuvo a +4,7 s. La comprobación de oficina leía una pared que queda fuera de la pantalla al desplazar la oficina hacia el láser (090). Antes hubo tres arranques descartados: en uno otra ventana cubría el juego y en dos el juego perdió el primer plano porque la PC estaba en uso.
  - Intento 3 (`intento3_noche1_pila_no_detectada`): el aviso salió a +126,1 s y la pila estaba en la cámara 12, con 162 píxeles verdes frente a 0 sin ella. La detección exigía además más blanco, y la franja de estática en movimiento lo alteraba, así que no la reconoció. Desde entonces sólo se usa el verde.
  - Intento 4 (`intento4_noche2_intruso`): otra ventana tenía el primer plano y la PC estaba en uso al iniciar Noche 2, así que el guion midió tarde el inicio de la noche. Llegó a la cámara 8 después del tick de 80 s e Intruso atacó (055–056). El guion no detectó el Game Over y siguió hasta terminar su horario (070). La pasada final acotó el inicio de la sala, vigiló la cámara 8 en cada tick y comprobó que el juego siguiera en la oficina.
- 37 líneas de `registro_windows.txt`, de las 18:32:39 en adelante, sólo llegaron a la consola, porque un monitor de archivos tenía abierto el registro. Se copiaron después desde la salida del guion, con una nota a las 18:45:59.
- La pasada final de Noche 2 guardó 050, 051, 052, 055 y 056 con sufijo `_b`, porque los nombres ya existían. Las del intento 4 se movieron a su subcarpeta y se quitó el sufijo; el cambio consta en el registro.
- En la cámara 17, el recuadro del aviso (x 240–790, y 596–656) se superpone en el código al botón DAR CUERDA (x 500–770, y 540–635). Ninguna captura muestra ambos a la vez.
- Después de un apagón ya no aparecen pilas en esa noche, porque `Alarm_0` sale sin programar la siguiente.
- El `progreso.ini` de Windows se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256.
