# Actualización 0.1.17 (1017) · Noches 3 y 4, oficina nocturna y mejoras

Registro real del 12 de diciembre de 2026, Ciudad de México. **Estado vigente: 0.1.17 (1017) PUBLICADA en Producción y Prueba cerrada - Alpha (junto con la descripción actualizada de la ficha). Envío ID 5: enviado el 12 dic 2026 a las 11:12 a.m. y publicado el 12 dic 2026 a las 11:21 a.m. (Ciudad de México), confirmado directamente en Play Console y visible en la ficha pública de Google Play («Actualización: 12 dic 2026»).**

## 1. Punto de partida en Git (`origin/main`)

Desde la actualización anterior `0.1.10 (1010)` (`dcfffa8`), `origin/main` integró los siguientes cambios hasta el commit de publicación `1dbd3a7` (*Activar alucinaciones en cámaras, desbloqueo de Noche 4 y versión 0.1.17 (1017) (#22)*):

1. **PR #15 / #10 (`fee60d7`):** General Tecla (caja musical en CAM 17), oficina compartida en Noche 2 y limpieza de auditoría (`docs/auditoria-pr-5.md`).
2. **PR #13 (`6324a44`):** Pila de batería coleccionable en el sistema de cámaras.
3. **PR #16 (`c98904c`):** Minijuego interactivo tras completar la Noche 1.
4. **PR #12 (`015dedd`):** Noche 3 con la Operadora, llamadas telefónicas y botón de aturdimiento.
5. **PR #11 (`5f0afd3`):** Oficina nocturna con palanca del láser y terminal CRT en el monitor.
6. **PR #20 / #14 (`b7c56ef`):** Noche 4 de Alexis177 con vista trasera y caja musical del General Tecla.
7. **PR #21 (`6896baf`):** Registro de verificación de sonidos de Noche 4 en `docs/LICENCIAS.md` y actualización de `AGENTS.md`.
8. **PR #22 (`1dbd3a7`):** Activación de alucinaciones «TE VEO» también con las cámaras arriba (`obj_CajaMusical`), desbloqueo de «Noche 4» en el menú únicamente cuando `noche_ganada >= 3` y ocultamiento inmediato al borrar progreso (`obj_Extras`, `obj_Opciones`), registro de aprobación del propietario para Play en `docs/LICENCIAS.md`, versión `"option_android_version":"0.1.17"` y `"option_windows_version":"0.1.17.0"`, y QA completa en `docs/qa/noche4-alucinaciones-desbloqueo-0.1.17.md`.

Conserva créditos originales de Carlos Adrián Hernández Torres y colaboradores; continuación y distribución de Gabriel Hurtado Avilés.

## 2. Compilación y verificación de artefactos

Compilados desde `d669b08` (árbol de juego idéntico al probado en `1dbd3a7`, Game tree SHA-256 `698da0d474cb262c42fed1727b24577530b68ed339015f899eea4f468ea26af0`) mediante `Igor.exe` (GameMaker LTS 2026 `runtime 2026.1.1.30`, destino Android VM, configuración `Default`), sin leer ni almacenar contraseñas:

| Artefacto | Tamaño | SHA-256 |
|---|---:|---|
| `Five-Nights-at-ESCOM-0.1.17-1017-release.aab` | `48,892,613` bytes | `AD6AF8F9CB5E49D7351AC03E32D980EB45C1EA72CF5ADBDAB2C2FC24767B0855` |
| `Five-Nights-at-ESCOM-0.1.17-1017-release.apk` | `58,433,654` bytes | `6F657ADFB0AA9371887F1EA29AA0CE32896F306BC1CFD7AE8FC74DDF3F117CF0` |

- `bundletool 1.18.3` validó el AAB (`PAGE_ALIGNMENT_16K`); `jarsigner` y `apksigner` confirmaron la firma existente (`CN=Gabriel Hurtado Aviles`, certificado SHA-256 `59:0D:41:B6:D2:37:61:C0:DD:8C:4E:7E:E5:88:AA:88:10:6F:57:37:D8:32:2E:EA:D3:86:F3:FA:96:8A:B4:D3`).
- Paquete `ovh.gabrielhuav.fivenightsatescom`, versión `0.1.17` (`1017`), `minSdkVersion 24`, `targetSdkVersion 36`, `arm64-v8a` y únicamente permiso `DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`.
- Alineación 16 KB validada estáticamente en los segmentos `PT_LOAD` de `libyoyo.so` y desplazamiento ZIP del APK (`verificacion_paquetes_0.1.17.json`). Los chunks de `game.droid` entre APK y AAB sólo difieren en `GEN8`.
- `python tools/validate_project.py`: `358` recursos válidos.

## 3. Pruebas y límites

Registro completo de casos en [noche4-alucinaciones-desbloqueo-0.1.17.md](../qa/noche4-alucinaciones-desbloqueo-0.1.17.md):

- **Windows VM:** Pasada T (`ALUCINACION_PRUEBA true`, revertida inmediatamente sin diff) y pasada W normal: F8 deshabilitado en compilación normal, alucinación natural con cámaras arriba a los `21,99 s`, entrada «Noche 4» oculta con `noche_ganada = 0` y `2`, activa con `noche_ganada = 3`, cuerda trasera al `100 %`, pausa y ocultamiento inmediato al borrar progreso en Opciones. `progreso.ini` restaurado con su SHA-256 original.
- **Android (`FiveNightsESCOM_Test`, `emulator-5554`):** actualización con `adb install -r` sobre `1016`, verificación de `v0.1.17` y progreso conservado, Noche 3 con oficina nocturna/láser/terminal/cámaras/pausa táctil, Noche 4 con alucinación natural en cámaras (`AND_10`, `397 px` en `x < 800` a los `51,1 s`), cuerda trasera (`61,0 % -> 100,0 %`) y borrado de progreso inmediato y persistente tras reiniciar. El emulador conserva instalada la `1017`.
- **Límites:** sin pruebas en el teléfono físico (`har4qgmnr8aege6t`) ni nueva medición acústica en esta ronda; emulador de 4 KB (compatibilidad 16 KB verificada de forma estática).

## 4. Publicación en Google Play Console (`Envío ID 5`)

Con autorización expresa del propietario (quien cargó manualmente el AAB `0.1.17 (1017)` en el borrador de Alpha):

1. **Prueba cerrada - Alpha (`PLAY_01`, `PLAY_02`):** paquete **`1017 (0.1.17)`** reemplazando a `1010 (0.1.10)`. Nombre interno `0.1.17 (1017) · Noches 3 y 4, oficina y mejoras` y notas `es-419` alineadas con `git` (`origin/main` `1dbd3a7`). `0` errores bloqueantes y `2` advertencias de diagnóstico habituales para `1017` (sin archivo de desofuscación R8/Proguard ni símbolos nativos). Tamaño `48.5 MB` (`-38.2 MB`), `9,158` teléfonos compatibles, `100.0 %` sin modificar países ni la lista de verificadores `26-O Y 2027-1`.
2. **Producción (`PLAY_03`, `PLAY_04`):** creada nueva versión agregando **`1017 (0.1.17)`** desde la biblioteca de artefactos, con idéntico nombre, notas `es-419`, `0` errores bloqueantes, las mismas `2` advertencias y lanzamiento al `100.0 %` disponible en los países ya configurados.
3. **Ficha de Play Store predeterminada (`es-419`) (`PLAY_05`, `PLAY_06`):** actualizada la **Descripción completa** (`805/4000` caracteres) indicando que el juego está publicado en producción, es jugable e incorpora las nuevas mecánicas mientras continúa su desarrollo. Se conservaron las `4` capturas previas (`captura_01_menu.png` a `captura_04_camara02.png`) por la restricción de carga de archivos del navegador en `play.google.com`; quedan listas `8` capturas nuevas (`1280×720`) en `ficha_nueva\` para carga manual mediante arrastrar y soltar si el propietario lo desea.
4. **Envío y publicación confirmada (`PLAY_07` a `PLAY_12`):**
   - Con **Publicación administrada desactivada**, se confirmaron los `3` cambios (**Producción**, **Prueba cerrada - Alpha** y **Fichas de Play Store**) mediante **«Enviar 3 cambios a revisión»** -> **«Envía cambios a revisión»**.
   - **Envío ID 5** registrado el **12 dic 2026 a las 11:12 a.m.** (Ciudad de México) en estado inicial **En revisión**.
   - En comprobación directa de sólo lectura posterior (12 dic 2026 a las 12:08), [Detalles del envío 5](https://play.google.com/console/u/0/developers/7500976678857575574/app/4976238243139466166/publishing/submission-activity/5/details) confirmó **Estado: Publicado · El dic 12, 2026, 11:21 a.m.** junto con la notificación de publicación de la actualización.

**Resultado real:** `0.1.17 (1017)` está **publicada** tanto en **Producción** como en **Prueba cerrada - Alpha**, junto con la descripción actualizada de la ficha. La confirmación procede del estado **Publicado** verificado directamente en Play Console (12 dic 2026, 12:08) y de la comprobación del propietario ese mismo día en la ficha pública de Google Play (`Actualización: 12 dic 2026`).

## 5. Entregables locales conservados

- Carpeta de publicación: `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Actualizacion Noches 3 y 4 2026-12-11` (`INFORME_ACTUALIZACION_0.1.17.md`, `compilaciones\`, `capturas\indice.md` con `AND_01`–`AND_16` y `PLAY_01`–`PLAY_12`, `ficha_nueva\` con `01`–`08` + `procedencia.md`, `Actualizar_Five_Nights_at_ESCOM_GameMaker_0.1.17_PUBLICADA.pptx`, `indice_pasos_0.1.17.json` y `QA_PRESENTACION_0.1.17.md`).
- Evidencias previas en Windows VM: `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Pruebas Noche4 Alucinaciones Desbloqueo 2026-12-11`.
- Se conservan intactas las entregas anteriores (`Actualizacion Noche 2`, `Actualizacion Opciones y Pausa 2026-11-14`, `Primer lanzamiento publico 2026-11-21`) y la presentación de referencia original (`SHA-256: 6F76FCE4F8AEA0117CECDD3086A79BC93605F03D1C03448F9B37178C98EA392F`).
