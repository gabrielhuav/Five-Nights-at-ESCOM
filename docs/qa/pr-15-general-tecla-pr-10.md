# QA del PR #15 con el PR #10 integrado

Fecha: 8 de diciembre de 2026.

Código probado: `49eedc1`, sobre la fusión `a09cf88` de `feature/general-tecla` (`19816f5`) con `codex/fix-audit-pr-5` (`95506ff`). En Windows el árbol de trabajo estaba limpio al compilar. El APK de Android se compiló desde `099380b`, que tiene el mismo árbol del juego, con dos cambios locales de metadatos que se describen abajo.

Game tree SHA-256: `cb015f5ed92afa447e1fa12d815734fd1bd3b7522089d37509115ded9b2bc4ed`

## Entorno

### Windows

- Windows 11 Pro 10.0.26300, pantalla al 150 %.
- GameMaker LTS: IDE 2026.0.0.16 y runtime 2026.0.0.23. Destino Windows VM, ejecutado con Run desde el IDE. Ventana del juego de 1280×720.
- Entrada automatizada de Windows con pulsaciones de 50 a 120 ms, enviada sólo con el juego en primer plano y el punto de destino visible.
- Capturas PNG de 1280×720 tomadas de la ventana del juego. Se guardan fuera del repositorio, junto con un índice y registros con hora, en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR15 General Tecla 2026-12-08\capturas`.

### Android

- APK local 0.1.11 (código 1011), creado con Crear ejecutable en GameMaker LTS IDE 2026.1.1.34 y runtime 2026.1.1.30. Esa actualización del IDE estaba pendiente y se aplicó al abrirlo para compilar; también se instaló el módulo Android del runtime.
- Para compilar se cambiaron dos líneas locales, que no se subieron y se revirtieron después. `option_android_version` pasó de 0.1.10 a 0.1.11 para obtener el código 1011, y el IDE escribió `IDEVersion` 2026.1.1.34 en el `.yyp`. El árbol del APK, calculado como en `tools/validate_qa.py`, es `5d42a5996350a1aa3337c59acc921c38a939df4a97358a448b9954822a7c01cc`.
- Antes de elegir el código, «Todos los paquetes» de Play Console mostraba 1010 como el más alto. El 1011 queda usado por este APK local, que no se subió a Google Play. La siguiente subida debe usar 1012 o más.
- APK de 47 970 491 bytes, SHA-256 `2d8d1a1f016e0a9dabe61f53c1ee80fac323dda97848bf7abb33d77d01f4d85f`. Paquete `ovh.gabrielhuav.fivenightsatescom`, minSdk 24, targetSdk 36, sólo arm64-v8a y un único permiso, `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`. Firma v2 con la llave de carga existente: certificado SHA-256 `590d41b6d23761c0dd8c4e7ee588aa88106f5737d8322eead386f3fa968ab4d3`, el mismo de la 0.1.10. `libyoyo.so` está alineada a 16 KB.
- Emulador `FiveNightsESCOM_Test`: Android 16 (API 36), imagen x86_64 con traducción ARM64, páginas de 4 KB y pantalla horizontal de 1600×720. El juego ocupa los 1280×720 centrales.
- Entrada por `adb`, dirigida sólo al emulador: toques de 120 ms con `input swipe`, toques sostenidos con `input motionevent` y Ctrl+Shift+N con `input keycombination -t 600`.
- Capturas PNG de 1600×720 tomadas con `screencap` (100–175), en la misma carpeta, con `registro_android.txt`. El APK, su verificación y el diff de la compilación están en la carpeta hermana `compilaciones`.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-STRUCT-01 | PASS | Python 3.7, `tools/validate_project.py` | Validó 301 recursos, los eventos, el orden de salas y la ausencia de marcadores de conflicto. Ningún archivo GML ni descriptor cita los recursos retirados. |
| QA-MENU-01 | PASS | Windows VM | Sin progreso, el menú muestra «Continuar (Noche 1)» atenuado y la versión v0.1.10.0 (001). |
| QA-N1-01 | PASS | Windows VM | Nuevo Juego abre el periódico y después la oficina de Noche 1 a las 10 PM (002–003). |
| QA-LASER-01 | PASS | Windows VM | Al pulsar el botón del láser, el cuadro pasa de rojo a verde y aparecen los haces en la puerta (004–005). |
| QA-GT-01 | PASS | Windows VM | La cámara 17 muestra a General Tecla en la mesa, el botón DAR CUERDA y el medidor en verde (006–008). |
| QA-GT-02 | PASS | Windows VM | Bajo 35 % el medidor pasa a amarillo con borde rojo. El «!» amarillo parpadea en la cámara (009–010) y en la oficina (011–012). |
| QA-GT-03 | PASS | Windows VM | Al mantener DAR CUERDA el botón se pone verde y el medidor se llena en unos 2 s (013–015). Al soltarlo ya no aparece el aviso (016). |
| QA-GT-04 | PASS | Windows VM | Sin cuerda, la mesa queda vacía con el «!» rojo a los 50 s (017–020). Cuatro segundos después aparecen el susto centrado, el Game Over de General Tecla y el menú (021–024). |
| QA-GT-05 | PASS | Windows VM | En Noche 2 General Tecla sigue activo. Con DAR CUERDA sostenido, el medidor permanece lleno durante 70 s (047–048). No se midió la duración de 35 s. |
| QA-WIN-01 | PASS | Windows VM | Ctrl+Shift+N en Noche 1 muestra las 6 AM y vuelve al menú (025–028). `progreso.ini` guarda `noche_ganada=1` y el menú ofrece «Continuar (Noche 2)». |
| QA-N2-01 | PASS | Windows VM | Continuar muestra «Noche 2 ¡Sobrevive hasta las 6 AM!» y abre la oficina compartida a las 10 PM (040–042). |
| QA-N2-02 | PASS | Windows VM | Una tecla omite la intro de Noche 2 y abre la oficina (060). |
| QA-INT-01 | PASS | Windows VM | En Noche 2, Intruso aparece en la cámara 1 (046). |
| QA-INT-02 | PASS | Windows VM | Sin vigilarlo, Intruso ataca 80,3 s después de entrar a la oficina. Siguen su susto, «¡Intruso te ha atrapado!» y el menú con «Continuar (Noche 2)» (049_00–049_15). |
| QA-PM-01 | PASS | Windows VM | El Game Over de Prismoso sigue funcionando: secuencia, «¡Prismoso te ha baleado!» y regreso al menú (intento 3, 006–008). |
| QA-LASER-02 | PASS | Windows VM | Cuatro pulsaciones a unos 120 ms dejan el láser apagado y sin haces (043). Cinco más lo dejan encendido con haces (044). El botón y los haces coinciden siempre. |
| QA-PAUSE-01 | PASS | Windows VM | P pausa y reanuda (061–062). Esc pausa (063), Reanudar continúa (064), el botón II pausa (065) y Salir al Menú vuelve al menú (066). |
| QA-OPT-01 | PASS | Windows VM | Música −10 % y Efectos +10 % muestran 80 % y 100 % (030–031). `progreso.ini` se actualiza en cuanto se pulsa. |
| QA-OPT-02 | PASS | Windows VM | Tras regresar dos veces al menú, Opciones conserva 80 % y 100 % (071). Después se restauraron a 90 % (072). |
| QA-OPT-03 | PASS | Windows VM | Borrar progreso pide confirmación (073). Cancelar conserva `noche_ganada=1` (074). Borrar elimina la sección `[progreso]` y conserva el volumen (075). |
| QA-OPT-04 | PASS | Windows VM | Tras borrar, el menú muestra de inmediato «Continuar (Noche 1)» atenuado (076). Pulsarlo no cambia nada (077). |
| QA-AND-01 | PASS | Android, `FiveNightsESCOM_Test` | La 0.1.11 (1011) se instaló sobre la 1010 sin perder datos. El menú muestra v0.1.11 y conserva «Continuar (Noche 2)» (101). |
| QA-AND-02 | PASS | Android, `FiveNightsESCOM_Test` | Tras actualizar, Opciones abre con Música y Efectos al 100 % (102) y Volver al menú regresa al menú (103). |
| QA-AND-03 | PASS | Android, `FiveNightsESCOM_Test` | Continuar muestra «Noche 2 ¡Sobrevive hasta las 6 AM!» (104) y abre a las 10 PM la oficina compartida, la misma de Noche 1 (105, 121). |
| QA-AND-04 | PASS | Android, `FiveNightsESCOM_Test` | Un toque omite la intro de Noche 2 y la oficina aparece 1,7 s después (114–115). |
| QA-AND-05 | PASS | Android, `FiveNightsESCOM_Test` | Cuatro toques de 50 ms en 643 ms dejan el láser apagado y sin haces (107). Cinco en 762 ms lo dejan encendido con haces (108). El botón y los haces coinciden. |
| QA-AND-06 | PASS | Android, `FiveNightsESCOM_Test` | En Noche 2, Intruso aparece en la cámara 1 (109) y General Tecla sigue en la cámara 17 (110). Con DAR CUERDA sostenido por toque, el botón se pone verde y el medidor sigue lleno durante 84 s reales (111_1–111_3). |
| QA-AND-07 | PASS | Android, `FiveNightsESCOM_Test` | El botón II muestra «JUEGO EN PAUSA» con Reanudar y Salir al Menú (116). Reanudar vuelve a la oficina (117) y Salir al Menú regresa al menú (118–119). |
| QA-AND-08 | PASS | Android, `FiveNightsESCOM_Test` | En Noche 1 por toque, la cámara 17 muestra a General Tecla con el medidor verde (120–124). Bajo 35 % el medidor pasa a amarillo y el «!» amarillo aparece en la cámara (163) y en la oficina (128). |
| QA-AND-09 | PASS | Android, `FiveNightsESCOM_Test` | Al mantener DAR CUERDA, el botón se pone verde y el medidor pasa de 23 % a lleno (129–131). Al soltarlo ya no hay aviso (132). |
| QA-AND-10 | PASS | Android, `FiveNightsESCOM_Test` | Sin cuerda, el medidor pasa a rojo bajo 15 % (164_cuerda_baja). En 0 la mesa queda vacía con el «!» rojo (164_mesa_vacia_20–31). Siguen el susto, «¡El General Tecla te ha extrangulado!» y el menú (165_r2_00–20; también 134–136). |
| QA-AND-11 | PASS | Android, `FiveNightsESCOM_Test` | Sin vigilarlo, con el láser encendido y DAR CUERDA sostenido (medidor al 100 %, 174_1–5), Intruso ataca 269,3 s reales después de entrar a la oficina. Siguen su susto, «¡Intruso te ha atrapado!» y el menú con «Continuar (Noche 2)» (175_00–31). |
| QA-AND-12 | PASS | Android, `FiveNightsESCOM_Test` | Borrar progreso pide confirmación (141). Cancelar mantiene «Continuar (Noche 2)» (142–143). Borrar deja «Continuar (Noche 1)» atenuado de inmediato (144–145) y tocarlo no hace nada (146). |
| QA-AND-13 | PASS | Android, `FiveNightsESCOM_Test` | Ctrl+Shift+N en Noche 1, con `input keycombination -t 600`, muestra las 6 AM (152) y vuelve al menú con «Continuar (Noche 2)» (154_00–07). |

## Límites y observaciones

- No se midió el audio, ni en Windows ni en Android. Opciones incluye snd_CajaMusica, snd_DarCuerda y snd_GeneralTeclaJS en sus listas de volumen, pero no se comprobó la ganancia de esos sonidos.
- Android se probó sólo en el emulador, no en un teléfono físico. La alineación de 16 KB se comprobó de forma estática, porque el emulador usa páginas de 4 KB.
- El emulador ejecutó el juego entre 0,3 y 0,7 veces la velocidad nominal, y la lógica cuenta fotogramas. Los tiempos de Android son tiempos reales del emulador, no medidas del juego.
- En la primera pasada de Android, Intruso no atacó en los 110 s reales de espera (112). Después la noche terminó sin observación directa y volvió el menú con «Continuar (Noche 2)» (113). La segunda pasada esperó más (QA-AND-11).
- En la primera pasada, el susto de General Tecla llegó antes de capturar la mesa vacía (134–136). La segunda pasada la capturó (164).
- La comprobación automática tomó el medidor rojo, de 15 % o menos, por vacío. Esos fotogramas se renombraron a `164_android_cuerda_baja_r2_00` … `_19`, y el cambio consta en `registro_android.txt`.
- Sin `-t`, el emulador no registró Ctrl+Shift+N (151). Con `-t 600` sí; en Windows el atajo funcionó con el teclado (QA-WIN-01).
- En Android, Opciones mostró 100 %, que también es el valor predeterminado. Esas capturas no demuestran que el volumen se conserve; eso se comprobó en Windows (QA-OPT-02 y QA-OPT-03).
- Al terminar, el emulador conserva la 1011 instalada y el menú con «Continuar (Noche 2)», como antes de actualizar.
- Los tres primeros intentos de Noche 1 terminaron con Prismoso. La automatización no desplazó la oficina y el láser quedó apagado: dos veces el cursor estaba sobre otra ventana y una vez se movió antes de cargar la oficina. Sus capturas están en las subcarpetas `intento1_descartado`, `intento2_descartado` e `intento3_descartado`. Sólo se citan para QA-PM-01.
- El primer clic en Efectos + de QA-OPT-01 no llegó al juego porque otra ventana cubría el botón. Se repitió tras mover la ventana del juego.
- La imagen spr_GeneralTeclaGO dice «extrangulado», también en Android (136, 165). La forma correcta es «estrangulado». No se modificó.
- snd_CajaMusica, snd_DarCuerda y snd_GeneralTeclaJS se empaquetan sin compresión, a diferencia de PERF-01. No se modificaron.
- Feather reportó 0 errores y 2 advertencias que ya existían: `room_speed` en obj_Intruso.
- El `progreso.ini` de Windows se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256.
