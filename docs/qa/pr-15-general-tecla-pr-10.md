# QA del PR #15 con el PR #10 integrado

Fecha: 8 de diciembre de 2026.

Código probado: `49eedc1`, sobre la fusión `a09cf88` de `feature/general-tecla` (`19816f5`) con `codex/fix-audit-pr-5` (`95506ff`). El árbol de trabajo estaba limpio al compilar.

Game tree SHA-256: `cb015f5ed92afa447e1fa12d815734fd1bd3b7522089d37509115ded9b2bc4ed`

## Entorno

- Windows 11 Pro 10.0.26300, pantalla al 150 %.
- GameMaker LTS: IDE 2026.0.0.16 y runtime 2026.0.0.23. Destino Windows VM, ejecutado con Run desde el IDE. Ventana del juego de 1280×720.
- Entrada automatizada de Windows con pulsaciones de 50 a 120 ms, enviada sólo con el juego en primer plano y el punto de destino visible.
- Capturas PNG de 1280×720 tomadas de la ventana del juego. Se guardan fuera del repositorio, junto con un índice y registros con hora, en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas PR15 General Tecla 2026-12-08\capturas`.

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

## Límites y observaciones

- No se midió el audio. Opciones incluye snd_CajaMusica, snd_DarCuerda y snd_GeneralTeclaJS en sus listas de volumen, pero no se comprobó la ganancia de esos sonidos.
- Android no se probó en esta ronda. Instalar en `FiveNightsESCOM_Test` requiere un código de versión nuevo, consultado antes en Play Console, y la firma con la llave de carga. Cambiar `options/android` también cambia el identificador del árbol del juego.
- Los tres primeros intentos de Noche 1 terminaron con Prismoso. La automatización no desplazó la oficina y el láser quedó apagado: dos veces el cursor estaba sobre otra ventana y una vez se movió antes de cargar la oficina. Sus capturas están en las subcarpetas `intento1_descartado`, `intento2_descartado` e `intento3_descartado`. Sólo se citan para QA-PM-01.
- El primer clic en Efectos + de QA-OPT-01 no llegó al juego porque otra ventana cubría el botón. Se repitió tras mover la ventana del juego.
- La imagen spr_GeneralTeclaGO dice «extrangulado». La forma correcta es «estrangulado». No se modificó.
- snd_CajaMusica, snd_DarCuerda y snd_GeneralTeclaJS se empaquetan sin compresión, a diferencia de PERF-01. No se modificaron.
- Feather reportó 0 errores y 2 advertencias que ya existían: `room_speed` en obj_Intruso.
- El `progreso.ini` de Windows se respaldó antes de las pruebas y se restauró al final con el mismo SHA-256.
