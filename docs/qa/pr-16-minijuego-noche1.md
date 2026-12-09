# QA del PR #16: minijuego después de Noche 1

Fecha: 9 de diciembre de 2026.

Código probado: `1c8992a`, en la rama `main` del fork de luisAgt, que es la cabeza del PR #16. Une main (`2e53f48`, con los PR #13, #15 y #18) en el PR con `a2c43ae` y agrega tres commits de corrección: `375795c`, `372fe37` y `1c8992a`. El PR agrega el minijuego `obj_MiniGameN1` en la sala `rm_MGN1`, con cinco sprites, y cambia `obj_WinManager/Alarm_4` para abrirlo después de ganar Noche 1.

Game tree SHA-256: `9c80dcbb4a5d117bc18f9fb9cdcc1b4120cb4d29b0f9bc0bba82d6944f27d85c`

## Correcciones hechas durante esta revisión

- `Alarm_4` abre el minijuego sólo en Noche 1. Al salir de los agradecimientos de Noche 2 vuelve al menú, como en main; antes también abría el minijuego.
- Control táctil o con ratón: mantener pulsada la mitad derecha de la pantalla avanza y la izquierda retrocede. El teclado (D o → y A o ←) sigue igual. Antes no había forma de jugar en Android.
- `rm_MGN1` pasa de 1366×768 a 1280×720, como las demás salas. El estudiante (y 755) y el profesor (y 450) quedan sobre el piso.
- `spr_student_MGN1` pasa de 4000×4000 a 400×400 y se dibuja a escala 1, antes 0,10.
- `spr_screamerMGN1` era una captura de la ventana del juego, de 1282×752. Se recortó a su área de cliente, 1280×720, sin la barra de título ni los bordes, y se rellenó de negro el puntero del ratón con su halo, que estaba sobre fondo negro.
- `spr_teacher_MGN1` era opaco, con fondo casi negro, y el profesor se veía dentro de un recuadro negro. El fondo conectado con los bordes de la imagen pasa a ser transparente. Se conservan las líneas del dibujo y un anillo negro de 8 px alrededor de las zonas de color, con 2 px de borde suave, como contorno exterior. Los píxeles de color no cambian y el bbox manual del `.yy` tampoco.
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
- La detección del profesor dependía de su recuadro negro, así que durante la pasada 3 ya no lo encontró (x −1). Su posición se midió después en las capturas, buscando su propio sprite a escala 0,25 en la fila y 450. En las capturas de la pasada 2 esa búsqueda dio las mismas posiciones que el recuadro: 1050 en 510 y 1176 en 511.
- Hubo tres pasadas completas con el mismo guion:
  - Pasada 1 (300–353, 00:29–00:31), con `375795c`. Todo funcionó, pero el screamer mostraba la barra de título de Windows y el puntero (340, 341_00), lo que llevó a `372fe37`.
  - Pasada 2 (500–553, 00:38–00:40), con `372fe37`. El profesor todavía tenía el recuadro negro, que después se quitó en `1c8992a`.
  - Pasada 3 (600–653, 01:09–01:11), con `1c8992a`, el árbol final. Los casos de Windows citan esta pasada. Antes del clic en los agradecimientos el guion esperó 37 s porque NVIDIA Overlay pasó al primer plano; no hubo entrada ajena.
- Antes de cada pasada se restauró el `progreso.ini` respaldado, con «Continuar (Noche 1)» deshabilitado.
- Capturas PNG de 1280×720 con índice y registro con hora (`registro_windows.txt`) en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR16 Minijuego Noche 1 2026-12-09\capturas`.

### Android

- APK local 0.1.13 (código 1013), creado con Construir > Crear ejecutable en GameMaker LTS IDE 2026.1.1.34 y runtime 2026.1.1.30, destino Android VM con la configuración Default. El IDE terminó con «SUCCESS: Package Program Complete» a los 1 min 43 s.
- El APK se compiló desde `372fe37`, antes de quitar el fondo negro del profesor en `1c8992a`. Por eso en las capturas de Android el profesor todavía aparece dentro del recuadro. Por decisión del propietario no se compiló otro APK, para no gastar el código 1014 en un cambio que sólo afecta a la transparencia de una imagen.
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
| QA-ART-01 | PASS | Python 3.7, Pillow, NumPy y SciPy | Las dos PNG del profesor, la compuesta y la de su capa, quedaron idénticas entre sí, de 1024×1024. Tienen 715 326 píxeles transparentes y 5 149 semitransparentes en el borde del contorno. Ningún píxel de color cambió, y el fondo transparente forma una sola zona conectada con los bordes de la imagen, sin huecos interiores. |
| QA-MG-01 | PASS | Windows VM | Nuevo Juego, oficina de Noche 1 (601) y Ctrl+Shift+N: las 6 AM (602) y, 9,4 s después del atajo, el minijuego en el escenario 1, con el estudiante en x 185 y el profesor en x 1050 (610). |
| QA-MG-02 | PASS | Windows VM | Con D sostenida 1,0 s el estudiante pasó de x 185 a 500 y el profesor de 1050 a 1176 (611). Con A sostenida 0,5 s el estudiante volvió a x 330 y el profesor salió por la derecha, fuera de la ventana (612). Según el código se detiene en x 1230, donde todo el dibujo queda más allá de los 1280 px. |
| QA-MG-03 | PASS | Windows VM | Ratón, que usa el mismo código que el toque: botón sostenido 1,0 s en la mitad derecha (1000, 380), estudiante de x 330 a 635 (613); 0,5 s en la mitad izquierda (300, 380), de x 635 a 480 (614). |
| QA-MG-04 | PASS | Windows VM | Al alcanzar al profesor apareció «ESCENARIO 2» con el estudiante de nuevo a la izquierda y el profesor en x 890 (620). Después, «ESCENARIO 3» con el otro fondo y el profesor en x 888 (630). El escenario 3 se jugó sólo con el ratón. |
| QA-MG-05 | PASS | Windows VM | Al alcanzarlo en el escenario 3 se vio el screamer a pantalla completa, sin barra de título ni puntero (640, 641_00–01). Desde 641_02, 1,7 s después de 640, el menú muestra «Continuar (Noche 2)» habilitado; antes de la pasada mostraba «Continuar (Noche 1)» deshabilitado (600). |
| QA-MG-06 | PASS | Windows VM | Sala de 1280×720: el fondo cubre la ventana y «ESCENARIO N» se lee arriba a la izquierda. El estudiante, a escala 1, está completo y sobre el piso. El profesor también pisa el piso y se ve completo de cerca (610, 620, 630). Al alejarse sale por la derecha: en 611 sólo se ven su mochila y parte de su brazo, y en 612–614 ya no aparece. |
| QA-MG-07 | PASS | Windows VM | «Continuar (Noche 2)», oficina (650) y Ctrl+Shift+N: 6 AM (651) y agradecimientos con «Toca la pantalla para continuar» (652). Tras un clic en (640, 420) se vieron el texto de la DEMO y los créditos (653_00–01). Desde 653_02, 1,9 s después del clic, apareció el menú, que seguía en 653_09. Ninguna de las 10 capturas mostró el minijuego. |
| QA-MG-08 | PASS | Windows VM | El profesor ya no tiene recuadro. Alrededor de su contorno negro se ve el fondo, tanto en `spr_FondoMG10` (610, 620) como en `spr_FondoMG11` (630). Cuando sale por la derecha no queda ningún resto negro en el borde de la ventana (611–614). Con el sprite anterior se veían el recuadro (510, 520, 530) y su borde a la derecha (512–514). |
| QA-AND-01 | PASS | Android, `FiveNightsESCOM_Test` | La 0.1.13 (1013) se instaló sobre la 1012 con `adb install -r` sin perder datos. Antes, el menú mostraba v0.1.12 y «Continuar (Noche 2)» (400); después muestra v0.1.13 y conserva «Continuar (Noche 2)» (401). |
| QA-AND-02 | PASS | Android, `FiveNightsESCOM_Test` | Nuevo Juego: la oficina de Noche 1 apareció 32,7 s después (402). Ctrl+Shift+N mostró las 6 AM (403) y, 14,2 s después del atajo, el minijuego en el escenario 1, con el estudiante en x 185 y el profesor en x 1050 (410). |
| QA-AND-03 | PASS | Android, `FiveNightsESCOM_Test` | Toque sostenido 1,5 s en la mitad derecha (1000, 380): el estudiante pasó de x 185 a 650 y el profesor de 1050 a 1230 (411). Toque sostenido 0,8 s en la mitad izquierda (300, 380): el estudiante volvió a x 430 (412). |
| QA-AND-04 | PASS | Android, `FiveNightsESCOM_Test` | Sólo con toques sostenidos en la mitad derecha se llegó a «ESCENARIO 2» (420) y a «ESCENARIO 3» con el otro fondo (430). Al alcanzar al profesor se vio el screamer, sin barra de título ni puntero (440). 1,9 s después ya estaba el menú con «Continuar (Noche 2)» (441_00–02, 442). Como el emulador ya tenía Noche 2 disponible, el guardado tras Noche 1 se comprobó en Windows (QA-MG-05). |
| QA-AND-05 | PASS | Android, `FiveNightsESCOM_Test` | «Continuar (Noche 2)», oficina (450) y Ctrl+Shift+N: 6 AM (451) y, 17,4 s después del atajo, los agradecimientos con «Versión en desarrollo · 0.1.13» y «Toca la pantalla para continuar» (452_00). Un toque en (640, 420) llevó al menú en 3,6 s (453_00), que seguía en 455. `Alarm_4` abre una sola sala, así que llegar al menú descarta el minijuego; ninguna captura lo mostró. |
| QA-AND-06 | N/A | Android, `FiveNightsESCOM_Test` | No se volvió a probar el profesor sin recuadro. El APK 1013 es de `372fe37`, anterior a `1c8992a`, y en sus capturas el profesor todavía aparece dentro del recuadro (410, 420, 430). Por decisión del propietario no se compiló otro APK, para no gastar el código 1014. El cambio sólo afecta a la transparencia de la imagen, comprobada en Windows (QA-MG-08). |

## Límites y observaciones

- No se midió el audio.
- Android se probó sólo en el emulador, no en un teléfono físico. La alineación de 16 KB se comprobó de forma estática, porque el emulador usa páginas de 4 KB.
- La transparencia del profesor se comprobó sólo en Windows. En las capturas de Android el profesor sigue dentro del recuadro porque el APK 1013 es anterior a `1c8992a` (QA-AND-06).
- El profesor también se aleja cuando el estudiante retrocede, porque la condición es `movimiento != 0` (611–612). Es la lógica original del PR y no se cambió.
- El minijuego no muestra instrucciones. En Android hay que descubrir que se avanza manteniendo pulsada la mitad derecha de la pantalla.
- El comentario de `obj_WinManager/Alarm_0` todavía dice que Noche 1 vuelve al menú; ahora pasa antes por el minijuego, que abre `Alarm_4`. No se cambió para no alterar el árbol probado.
- La pantalla de agradecimientos de Windows muestra «Versión en desarrollo 0.1.10.0», que sale de las opciones de Windows y no cambia con este PR.
- Al salir de los agradecimientos se ven durante un segundo el texto de la DEMO y otra vez los créditos antes del menú (653_00–01). Es la secuencia de salida de main; este PR sólo cambia el destino final.
- Al terminar, el emulador conserva la 1013 instalada y el menú con «Continuar (Noche 2)», como antes de actualizar.
- El `progreso.ini` de Windows se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256.
