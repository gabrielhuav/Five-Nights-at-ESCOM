# QA de Noche 4 (alucinaciones en cámaras y desbloqueo) y preparación 0.1.17 (1017)

Fecha: 11 de diciembre de 2026.

Código probado: `d669b08` en la rama `feat/noche4-alucinaciones-desbloqueo` (base `origin/main` `6896baf`). Incorpora:
1. Activación de las alucinaciones («TE VEO») también con las cámaras arriba (`obj_CajaMusical/Step_0.gml` y `Draw_64.gml`, sustituyendo `global.CambioCamara` por `global.blockCam`).
2. Entrada «Noche 4» del menú (`obj_Extras`) visible y activa únicamente con `noche_ganada >= 3` en `progreso.ini`, y ocultamiento inmediato al borrar progreso en Opciones (`obj_Opciones/Other_14.gml`).
3. Versión `0.1.17` (`option_android_version`) y `0.1.17.0` (`option_windows_version`).
4. Aprobación del propietario registrada en `docs/LICENCIAS.md` para distribuir en Google Play las voces de Noche 3, la oficina nocturna y los retratos de Noche 4.

Game tree SHA-256: `698da0d474cb262c42fed1727b24577530b68ed339015f899eea4f468ea26af0`

## Entorno

### Windows VM

- Windows 11 Pro; GameMaker LTS 2026 runtime `2026.1.1.30`, compilado con `Igor.exe` (`Windows PackageZip`, destino VM, configuración `Default`).
- Ventana `1280×720` automatizada dentro de la sesión de ejecución con `PostMessage` y capturada con `PrintWindow` (`QaGame.cs`); sin enviar `Esc` (pausa con `P`).
- Pasadas del 11 dic 2026 (sobre el árbol de código final; el cambio de versión a `0.1.17.0` sólo modifica `option_windows_version`):
  - **Pasada T** (`03:56`, compilación temporal con `#macro ALUCINACION_PRUEBA true`, revertida inmediatamente a `false` y verificada sin `diff`): F8 al frente (`T01`), con las cámaras arriba (`T02`) y en vista trasera (`T03`).
  - **Pasada W** (`03:57–03:58`, compilación normal con `#macro ALUCINACION_PRUEBA false`): menú con `noche_ganada = 0` (`W01`–`W02`), `noche_ganada = 2` (`W03`–`W04`), `noche_ganada = 3` (`W05`–`W13`, incluyendo F8 normal inactivo al frente y en cámaras, alucinación natural con cámaras arriba a los `21,99 s` del turno, vista trasera, dar cuerda y pausa) y borrado de progreso en Opciones (`W14`–`W17`).
- `progreso.ini` se respaldó antes de las pruebas y se restauró al terminar con SHA-256 idéntico (`6CE0EF2B2BE5F70746E16A60826F5D164E1925EB149690C04439485C2F6470C0`).
- Evidencias en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas Noche4 Alucinaciones Desbloqueo 2026-12-11\capturas\` (`indice.md` y `registro_windows.txt`).

### Android (`0.1.17` / código `1017`)

- Compilado desde `d669b08` con `Igor.exe` (runtime `2026.1.1.30`, destino Android VM, configuración `Default`), generando tanto el AAB como el APK release desde el mismo árbol:
  - **AAB release:** `Five-Nights-at-ESCOM-0.1.17-1017-release.aab`, `48 892 613` bytes, SHA-256 `AD6AF8F9CB5E49D7351AC03E32D980EB45C1EA72CF5ADBDAB2C2FC24767B0855`. `bundletool 1.18.3` validó el bundle (`PAGE_ALIGNMENT_16K`) y `jarsigner -verify` confirmó la firma (`CN=Gabriel Hurtado Aviles`, certificado SHA-256 `59:0D:41:B6:D2:37:61:C0:DD:8C:4E:7E:E5:88:AA:88:10:6F:57:37:D8:32:2E:EA:D3:86:F3:FA:96:8A:B4:D3`).
  - **APK release:** `Five-Nights-at-ESCOM-0.1.17-1017-release.apk`, `58 433 654` bytes, SHA-256 `6F657ADFB0AA9371887F1EA29AA0CE32896F306BC1CFD7AE8FC74DDF3F117CF0`. `apksigner` verificó firma v2 con el mismo certificado.
  - Paquete `ovh.gabrielhuav.fivenightsatescom`, `minSdkVersion 24`, `targetSdkVersion 36`, únicamente `arm64-v8a` y permiso `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`.
  - Alineación 16 KB verificada estáticamente en `libyoyo.so` (ELF `PT_LOAD` en AAB y APK, y desplazamiento ZIP sin comprimir múltiplo de 16384 en el APK). Los chunks de `game.droid` entre APK y AAB sólo difieren en `GEN8`.
- Emulador `FiveNightsESCOM_Test` (`emulator-5554`, Android 16 / API 36, `1600×720`): actualización con `adb -s emulator-5554 install -r` sobre la `1016`, verificando `AVD == FiveNightsESCOM_Test` antes de cada entrada.
- Evidencias en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Actualizacion Noches 3 y 4 2026-12-11\` (`capturas\registro_android.txt`, `compilaciones\verificacion_paquetes_0.1.17.json` y `ficha_nueva\`).

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-STRUCT-01 | PASS | Python, `tools/validate_project.py` | Validó 358 recursos, eventos de objetos, orden de salas y ausencia de marcadores de conflicto. |
| QA-WIN-F8-01 | PASS | Windows VM (`ALUCINACION_PRUEBA true`) | F8 mostró «TE VEO» al frente (`x<800 = 388 px`, `x>=800 = 52 px`; `T01`), con las cámaras arriba limitado al feed (`x<800 = 393 px`, `x>=800 = 0 px`; `T02`) y suprimido en vista trasera (`0 px`; `T03`). |
| QA-WIN-F8-02 | PASS | Windows VM (compilación normal) | F8 no mostró nada al frente (`0 px`; `W08`) ni con las cámaras arriba (`0 px`; `W08b`). |
| QA-WIN-HALL-CAM | PASS | Windows VM (compilación normal) | Alucinación natural «TE VEO» observada con las cámaras arriba a los `21,99 s` del turno, confinada al feed (`x<800 = 397 px`, `x>=800 = 0 px`; `W09`). |
| QA-WIN-UNLOCK-0 | PASS | Windows VM (compilación normal) | Con `noche_ganada = 0` (`W01`), «Noche 4» no aparece (`0 px`) y tocar `(169, 525)` mantiene el menú (`diff = 9,19` por estática; `W02`). |
| QA-WIN-UNLOCK-2 | PASS | Windows VM (compilación normal) | Con `noche_ganada = 2` (`W03`), «Continuar (Noche 3)» aparece y «Noche 4» queda oculta (`0 px`); tocar `(169, 525)` mantiene el menú (`diff = 0,00`; `W04`). |
| QA-WIN-UNLOCK-3 | PASS | Windows VM (compilación normal) | Con `noche_ganada = 3` (`W05`), «Noche 4» aparece (`468 px`) y abre la tarjeta y la oficina (`W06`–`W07`); dar cuerda recarga al `100 %` (`W11`) y `P` abre pausa (`W12`). |
| QA-WIN-ERASE | PASS | Windows VM (compilación normal) | Al borrar el progreso en Opciones (`W14`–`W15`), «Noche 4» desapareció de inmediato (`0 px`; `W16`) y su área no respondió al clic (`diff = 0,00`; `W17`). |
| QA-WIN-SAVE-REST | PASS | Windows VM | `progreso.ini` original restaurado con el mismo SHA-256 (`6CE0EF2B...6470C0`). |
| QA-AND-PKG-01 | PASS | `bundletool` / `jarsigner` / `apksigner` / Python | AAB y APK `0.1.17 (1017)` firmados con `59:0D:41...`, `minSdk 24`, `targetSdk 36`, sólo `arm64-v8a`, alineados a 16 KB y con `game.droid` idéntico salvo `GEN8`. |
| QA-AND-INST-01 | PASS | Android, `FiveNightsESCOM_Test` | `adb install -r` actualizó sobre `1016` (`versionCode=1017`, `versionName=0.1.17`) conservando `noche_ganada = 3` (`AND_01`: «Continuar (Noche 3)» y «Noche 4» visible con `474 px`). Un ANR inicial de `com.android.systemui` se cerró con `Wait`. |
| QA-AND-PRIV-01 | PASS | Android, `FiveNightsESCOM_Test` | Panel de Privacidad muestra «Versión 0.1.17» (`AND_02`) y regresa al menú. |
| QA-AND-N3-01 | PASS | Android, `FiveNightsESCOM_Test` | «Continuar (Noche 3)» abre la oficina nocturna (`AND_03`), la palanca enciende el láser con la terminal (`AND_04`), el monitor abre cámaras (`AND_05`) y la pausa táctil permite volver al menú (`AND_06`). |
| QA-AND-N4-01 | PASS | Android, `FiveNightsESCOM_Test` | «Noche 4» abre tarjeta (`AND_07`) y oficina (`AND_08`), abre cámaras (`AND_09`), captura alucinación natural «TE VEO» con las cámaras arriba (`x<800 = 397 px`, `x>=800 = 0 px` a los `51,1 s`; `AND_10`), vista trasera recarga de `61,0 %` a `100,0 %` en 4 s (`AND_11`–`AND_12`) y pausa sale al menú. |
| QA-AND-ERASE-01 | PASS | Android, `FiveNightsESCOM_Test` | Tras borrar progreso en Opciones (`AND_13`), «Noche 4» desapareció (`0 px`; `AND_14`), su zona no respondió (`AND_15`) y siguió oculta tras reiniciar la app (`0 px`; `AND_16`). |
| QA-AUDIO-01 | N/A | Windows VM y Android | No se midió el audio en esta ronda (ya probado en rondas previas de Noche 3 y Noche 4; los cambios actuales no modifican recursos de sonido). |
| QA-16KB-DEV | N/A | Emulador `FiveNightsESCOM_Test` | El emulador usa páginas de 4 KB; la compatibilidad 16 KB del AAB y APK `0.1.17` se verificó de forma estática en los ELF `PT_LOAD`, configuración `PAGE_ALIGNMENT_16K` y desplazamiento ZIP. |

## Límites y observaciones

- No se utilizó el teléfono físico conectado (`har4qgmnr8aege6t`).
- Al final de la pasada Android se borró el progreso en Opciones para validar el ocultamiento inmediato y persistente de «Noche 4», por lo que el emulador conserva instalada `0.1.17 (1017)` con `progreso.ini` reiniciado (`Continuar (Noche 1)`).
