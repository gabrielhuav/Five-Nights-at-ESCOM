# QA del PR #16: minijuego después de Noche 1

Fecha: 9 de diciembre de 2026.

Código probado: `372fe37`, en la rama `main` del fork de luisAgt, que es la cabeza del PR #16. Une main (`2e53f48`, con los PR #13, #15 y #18) en el PR con `a2c43ae` y agrega dos commits de corrección, `375795c` y `372fe37`. El PR agrega el minijuego `obj_MiniGameN1` en la sala `rm_MGN1`, con cinco sprites, y cambia `obj_WinManager/Alarm_4` para abrirlo después de ganar Noche 1.

Game tree SHA-256: `f9ad3ab2f85df0bf457d057f65781be48d573f6ec7ed20170fb87d16ec5678d7`

## Correcciones hechas durante esta revisión

- `Alarm_4` abre el minijuego sólo en Noche 1. Al salir de los agradecimientos de Noche 2 vuelve al menú, como en main; antes también abría el minijuego.
- Control táctil o con ratón: mantener pulsada la mitad derecha de la pantalla avanza y la izquierda retrocede. El teclado (D o → y A o ←) sigue igual. Antes no había forma de jugar en Android.
- `rm_MGN1` pasa de 1366×768 a 1280×720, como las demás salas. El estudiante (y 755) y el profesor (y 450) quedan sobre el piso.
- `spr_student_MGN1` pasa de 4000×4000 a 400×400 y se dibuja a escala 1, antes 0,10.
- `spr_screamerMGN1` era una captura de la ventana del juego, de 1282×752. Se recortó a su área de cliente, 1280×720, sin la barra de título ni los bordes, y se rellenó de negro el puntero del ratón con su halo, que estaba sobre fondo negro.
- Se quitó la carpeta `sprites/spr_MGN1/`, con 5 imágenes sin `.yy` ni referencias, y se dejó `sequences/sqn_CamDwn/sqn_CamDwn.yy` como en main.

## Comportamiento esperado según el código

- Al ganar Noche 1, `obj_WinTimer` guarda el progreso y `obj_WinManager` muestra las 6 AM. `Alarm_0`, a los 144 pasos, programa `Alarm_4` a 426 pasos, y éste abre `rm_MGN1`: unos 9,5 s a 60 fps.
- En `rm_MGN1` el estudiante empieza en x 180 y el profesor en x 1050. Con D o →, o con la mitad derecha pulsada, el estudiante avanza 5 px por paso; con A o ←, o con la mitad izquierda, retrocede. Mientras se mueve, en cualquier dirección, el profesor se aleja 2 px por paso hasta x 1230.
- Cuando el estudiante llega a 60 px del profesor, empieza el escenario siguiente con el estudiante en x 100 y el profesor en x 850. Los escenarios 1 y 2 usan `spr_FondoMG10` y el 3 `spr_FondoMG11`.
- Al alcanzarlo en el escenario 3 se muestra `spr_screamerMGN1` a pantalla completa durante 90 pasos (1,5 s) y se vuelve a `MenuPrincipal`, que ya ofrece «Continuar (Noche 2)».
- Al ganar Noche 2 se muestran los agradecimientos. Al tocar la pantalla, la secuencia de salida termina en `Alarm_4`, que vuelve a `MenuPrincipal` sin abrir el minijuego.

## Entorno

### Windows

- Windows 11 Pro 10.0.26300, pantalla al 150 %.
- GameMaker LTS: IDE 2026.1.1.34 y runtime 2026.1.1.30. Destino Windows VM, ejecutado con Run desde el IDE. Ventana del juego de 1280×720.
- Al abrir el proyecto, el IDE escribió `IDEVersion` 2026.1.1.34 en el `.yyp`. También volvió a guardar `.resource_order` y `fnt_Privacidad.yy` con finales de línea LF, sin cambios de contenido. Esos cambios no se suben y se revierten al terminar.
- Entrada automatizada de Windows, enviada sólo con el juego en primer plano. Si había entrada ajena en la PC, el guion esperaba sin ella antes de seguir.
- Detección automática en las capturas de la ventana del juego:
  - minijuego: piso azul en el borde inferior, presente en los dos fondos;
  - estudiante: x media de su camisa amarilla;
  - profesor: borde izquierdo de su recuadro negro;
  - escenario 3: casilleros donde los escenarios 1 y 2 muestran la ventana del fondo.
- Antes de usarla, la detección se comprobó con escenas armadas con los mismos sprites, donde dio el estudiante y el profesor a 2–5 px de su posición, y con capturas del menú y la oficina del PR #13, donde no detectó el minijuego.
- Hubo dos pasadas completas con el mismo guion:
  - Pasada 1 (300–353, 00:29–00:31), con `375795c`. Todo funcionó, pero el screamer mostraba la barra de título de Windows y el puntero (340, 341_00), lo que llevó a `372fe37`.
  - Pasada 2 (500–553, 00:38–00:40), con `372fe37`. Los casos de Windows citan esta pasada.
- Antes de cada pasada se restauró el `progreso.ini` respaldado, con «Continuar (Noche 1)» deshabilitado.
- Capturas PNG de 1280×720 con índice y registro con hora (`registro_windows.txt`) en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR16 Minijuego Noche 1 2026-12-09\capturas`.

### Android

- APK local 0.1.13 (código 1013), creado con Construir > Crear ejecutable en GameMaker LTS IDE 2026.1.1.34 y runtime 2026.1.1.30, destino Android VM con la configuración Default. El IDE terminó con «SUCCESS: Package Program Complete» a los 1 min 43 s.
- Para compilar se cambiaron dos líneas locales, que no se suben y se revierten al terminar. `option_android_version` pasó de 0.1.10 a 0.1.13 para obtener el código 1013, y el IDE escribió `IDEVersion` 2026.1.1.34 en el `.yyp`. El árbol del APK, calculado como en `tools/validate_qa.py`, es `f994c1a844ed9a62ffcca2ecb33addbc3566f3512283de58ddd8f7c363c26103`.
- El 8 de diciembre Play Console mostraba 1010 como el código más alto, según el registro del PR #15. El 1011 y el 1012 ya estaban usados por los APK locales de los PR #15 y #13. El 1013 queda usado por este APK local, que no se subió a Google Play. La siguiente subida debe usar 1014 o más.
- APK de 50 174 035 bytes, SHA-256 `63d8eafa66fb441b4517d944a3ae5e1847698f464049aef5e0dde91282611b06`. Paquete `ovh.gabrielhuav.fivenightsatescom`, minSdk 24, targetSdk 36, sólo arm64-v8a y un único permiso, `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. Firma v2 con la llave de carga existente: certificado SHA-256 `590d41b6d23761c0dd8c4e7ee588aa88106f5737d8322eead386f3fa968ab4d3`, el mismo de la 0.1.10. `libyoyo.so` está alineada a 16 KB, tanto su posición en el ZIP como el `p_align` de sus segmentos `PT_LOAD`.
- Emulador `FiveNightsESCOM_Test`: Android 16 (API 36), imagen x86_64 con traducción ARM64, páginas de 4 KB y pantalla horizontal de 1600×720. El juego ocupa los 1280×720 centrales. Arrancó desde su instantánea rápida, con la 1012 del PR #13 instalada y el menú en pantalla.
- Entrada por `adb`, dirigida sólo a ese emulador; antes de enviar nada se comprobaba el nombre del AVD. Toques de 120 ms con `input swipe`, toques sostenidos con `input motionevent` y Ctrl+Shift+N con `input keycombination -t 600`.
- La misma detección del minijuego, aplicada a los 1280×720 centrales. El menú se reconoce por la ausencia de color y por el texto blanco de «Nuevo Juego»; con las capturas de Windows y del PR #13 separó el menú de todas las demás pantallas.
- Los tiempos de Android son tiempos reales del emulador, no medidas del juego: la lógica cuenta fotogramas y la velocidad del emulador varía.
- Capturas PNG de 1600×720 tomadas con `screencap` (400–455), en la misma carpeta, con `registro_android.txt`. El APK, su verificación y el diff de la compilación están en la carpeta hermana `compilaciones`.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-STRUCT-01 | PASS | Python 3.7, `tools/validate_project.py` | Validó 310 recursos, los eventos, el orden de salas y la ausencia de marcadores de conflicto. |
| QA-MG-01 | PASS | Windows VM | Nuevo Juego, oficina de Noche 1 (501) y Ctrl+Shift+N: las 6 AM (502) y, 9,3 s después del atajo, el minijuego en el escenario 1, con el estudiante en x 185 y el profesor en x 1050 (510). |
| QA-MG-02 | PASS | Windows VM | Con D sostenida 1,0 s el estudiante pasó de x 185 a 500 y el profesor de 1050 a 1176 (511). Con A sostenida 0,5 s el estudiante volvió a x 335 y el profesor llegó a su tope, x 1230 (512). |
| QA-MG-03 | PASS | Windows VM | Ratón, que usa el mismo código que el toque: botón sostenido 1,0 s en la mitad derecha (1000, 380), estudiante de x 335 a 640 (513); 0,5 s en la mitad izquierda (300, 380), de x 640 a 485 (514). |
| QA-MG-04 | PASS | Windows VM | Al alcanzar al profesor apareció «ESCENARIO 2» con el estudiante de nuevo a la izquierda y el profesor cerca de x 900 (520). Después, «ESCENARIO 3» con el otro fondo (530). El escenario 3 se jugó sólo con el ratón. |
| QA-MG-05 | PASS | Windows VM | Al alcanzarlo en el escenario 3 se vio el screamer a pantalla completa, sin barra de título ni puntero (540, 541_00). Desde 541_01, 1,1 s después de 540, el menú muestra «Continuar (Noche 2)» habilitado; antes de la pasada mostraba «Continuar (Noche 1)» deshabilitado (500). |
| QA-MG-06 | PASS | Windows VM | Sala de 1280×720: el fondo cubre la ventana y «ESCENARIO N» se lee arriba a la izquierda. El estudiante, a escala 1, está completo y sobre el piso. El profesor también pisa el piso y se ve completo de cerca (510, 520, 530); al alejarse hasta x 1230 sale por la derecha y sólo queda a la vista el borde de su recuadro negro (511–514). |
| QA-MG-07 | PASS | Windows VM | «Continuar (Noche 2)», oficina (550) y Ctrl+Shift+N: 6 AM (551) y agradecimientos con «Toca la pantalla para continuar» (552). Tras un clic en (640, 420) se vieron el texto de la DEMO y los créditos (553_00–01). Desde 553_02, 1,9 s después del clic, apareció el menú, que seguía en 553_09. Ninguna de las 10 capturas mostró el minijuego. |
| QA-AND-01 | PASS | Android, `FiveNightsESCOM_Test` | La 0.1.13 (1013) se instaló sobre la 1012 con `adb install -r` sin perder datos. Antes, el menú mostraba v0.1.12 y «Continuar (Noche 2)» (400); después muestra v0.1.13 y conserva «Continuar (Noche 2)» (401). |
| QA-AND-02 | PASS | Android, `FiveNightsESCOM_Test` | Nuevo Juego: la oficina de Noche 1 apareció 32,7 s después (402). Ctrl+Shift+N mostró las 6 AM (403) y, 14,2 s después del atajo, el minijuego en el escenario 1, con el estudiante en x 185 y el profesor en x 1050 (410). |
| QA-AND-03 | PASS | Android, `FiveNightsESCOM_Test` | Toque sostenido 1,5 s en la mitad derecha (1000, 380): el estudiante pasó de x 185 a 650 y el profesor de 1050 a 1230 (411). Toque sostenido 0,8 s en la mitad izquierda (300, 380): el estudiante volvió a x 430 (412). |
| QA-AND-04 | PASS | Android, `FiveNightsESCOM_Test` | Sólo con toques sostenidos en la mitad derecha se llegó a «ESCENARIO 2» (420) y a «ESCENARIO 3» con el otro fondo (430). Al alcanzar al profesor se vio el screamer, sin barra de título ni puntero (440). 1,9 s después ya estaba el menú con «Continuar (Noche 2)» (441_00–02, 442). Como el emulador ya tenía Noche 2 disponible, el guardado tras Noche 1 se comprobó en Windows (QA-MG-05). |
| QA-AND-05 | PASS | Android, `FiveNightsESCOM_Test` | «Continuar (Noche 2)», oficina (450) y Ctrl+Shift+N: 6 AM (451) y, 17,4 s después del atajo, los agradecimientos con «Versión en desarrollo · 0.1.13» y «Toca la pantalla para continuar» (452_00). Un toque en (640, 420) llevó al menú en 3,6 s (453_00), que seguía en 455. `Alarm_4` abre una sola sala, así que llegar al menú descarta el minijuego; ninguna captura lo mostró. |

## Límites y observaciones

- No se midió el audio.
- Android se probó sólo en el emulador, no en un teléfono físico. La alineación de 16 KB se comprobó de forma estática, porque el emulador usa páginas de 4 KB.
- El sprite del profesor, `spr_teacher_MGN1`, tiene fondo negro opaco, así que se ve dentro de un recuadro negro (510, 520, 530). Es el arte del PR y se dejó igual: corregirlo requiere una imagen con transparencia.
- El profesor también se aleja cuando el estudiante retrocede, porque la condición es `movimiento != 0` (512). Es la lógica original del PR y no se cambió.
- El minijuego no muestra instrucciones. En Android hay que descubrir que se avanza manteniendo pulsada la mitad derecha de la pantalla.
- El comentario de `obj_WinManager/Alarm_0` todavía dice que Noche 1 vuelve al menú; ahora pasa antes por el minijuego, que abre `Alarm_4`. No se cambió para no alterar el árbol probado.
- La pantalla de agradecimientos de Windows muestra «Versión en desarrollo 0.1.10.0», que sale de las opciones de Windows y no cambia con este PR.
- Al salir de los agradecimientos se ven durante un segundo el texto de la DEMO y otra vez los créditos antes del menú (553_00–01). Es la secuencia de salida de main; este PR sólo cambia el destino final.
- Al terminar, el emulador conserva la 1013 instalada y el menú con «Continuar (Noche 2)», como antes de actualizar.
- El `progreso.ini` de Windows se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256.
