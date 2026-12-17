# Traspaso a la Mac · 17 de diciembre de 2026

Contexto para continuar *Five Nights at ESCOM* en la Mac del propietario con un agente nuevo. Lo vigente está en `AGENTS.md` de `main`; este archivo resume lo que hace falta para la exportación a iOS y lo que sólo existe en la PC Windows.

## Estado al traspaso

- `main` en `d097498` (PR #25). No hay PR abiertos.
- Google Play: 0.1.17 (1017) publicada el 12 dic 2026 en Producción y Alpha (Envío ID 5). La próxima subida de Android usa 1018 o mayor.
- iOS: la preparación está en `main` desde el PR #24 (`0280c49`). Ver `docs/publicacion/PREPARACION_IOS_APP_STORE.md` y `docs/qa/preparacion-ios-0.1.17.md`. Falta todo lo que necesita la Mac: compilar con GameMaker y Xcode, probar en simulador o iPhone, y, con autorización expresa, subir a TestFlight y App Store Connect.
- La política pública de GitHub Pages ya cubre Google Play y App Store (`7b3b244` en `prepare/google-play-closed-test`).

## Mensaje para el agente de la Mac

```text
Vamos a continuar Five Nights at ESCOM (GameMaker LTS 2026) en esta Mac para exportarlo a iOS. Clona https://github.com/gabrielhuav/Five-Nights-at-ESCOM.git (rama main; nunca uses upstream) y lee completos AGENTS.md y docs/publicacion/TRASPASO_MAC_2026-12-17.md; sigue la sección «Prompt de traspaso». Dame primero un resumen corto de lo que vas a hacer y pídeme autorización antes de cualquier push, PR, unión, firma con mi cuenta de Apple o envío a TestFlight, App Store, Google Play o Pages.
```

## Prompt de traspaso

1. **Repositorio.** Trabaja sólo en el fork `gabrielhuav/Five-Nights-at-ESCOM`, en `main` o en una rama nueva. `main` exige PR, una aprobación de @gabrielhuav y los checks `project-integrity` y `validate-gamemaker-project`. Valida con `python3 tools/validate_project.py`. Conserva el formato nativo de GameMaker en `.yy`, `.yyp` y `.resource_order`: no los reescribas con herramientas JSON. Al abrir el proyecto, el IDE puede escribir `IDEVersion` en el `.yyp`: no subas ese cambio salvo que se pida.
2. **Herramientas.** Comprueba qué versiones de GameMaker LTS (IDE y runtime) y de Xcode hay en la Mac. En Windows se usaron el IDE 2026.1.1.34 y el runtime 2026.1.1.30; si la Mac tiene otras, dilo antes de compilar.
3. **Firma.** No busques, leas ni guardes contraseñas, certificados, llaves privadas ni el Team ID en Git ni en documentos. Pide al propietario que configure su Team ID en Options > iOS > General o la firma automática en Xcode.
4. **Compilación y prueba.** Sigue la sección 2 de `docs/publicacion/PREPARACION_IOS_APP_STORE.md`: destino iOS, Run en simulador o iPhone en horizontal, y comprueba que «Salir» no aparece, que Privacidad muestra el texto de iOS (páginas 1 y 2), que la pausa no menciona «ESC / P», y que Opciones, cámaras con el indicador Home diferido, láser, minijuego, audio, el video `vd_PSJS1.mp4` y las Noches 1 a 4 funcionan al tacto sin que la pantalla se apague.
5. **QA.** Registra el resultado en un documento nuevo en `docs/qa/`, con la línea `Game tree SHA-256` y la tabla de casos (`PASS` o `N/A` con motivo), y valida con `python3 tools/validate_qa.py origin/main HEAD`. Guarda las capturas PNG numeradas, de hasta 1600 px de ancho, con un índice, en una carpeta de evidencias fuera del repo. No declares probado lo que no se ejecutó.
6. **Versión.** Bundle ID `ovh.gabrielhuav.fivenightsatescom`, versión 0.1.17, build 1, configurados en `options/ios/options_ios.yy`. No los cambies sin decirlo.
7. **Publicación.** Archivar en Xcode (`Product > Archive`) está bien. Subir a TestFlight o App Store Connect, enviar a revisión o cambiar la ficha requiere autorización expresa, una vez por acción. No garantices la aprobación de Apple ni presentes una compilación subida o en revisión como publicada.
8. **Ficha de App Store.** Los metadatos y las capturas están en la PC Windows (ver abajo). Pídele al propietario que los copie a la Mac si hacen falta.
9. **Al terminar.** Abre un PR con el QA y la actualización de `AGENTS.md`, y espera la aprobación del propietario antes de unirlo.

## Lo que sólo existe en la PC Windows

Rutas útiles cuando se vuelva a trabajar en Windows. No existen en la Mac.

- **Repositorio:** `C:\dev\Five-Nights-at-ESCOM` (también abierto en GitHub Desktop; cambiar de rama sólo con permiso).
- **Entregas y evidencias:** `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\`.
  - `Preparacion iOS App Store 2026-12-12\`: `METADATOS_APP_STORE_CONNECT.md`, `ficha_app_store\` (ícono de 1024×1024 y capturas de 2688×1242 y 2208×1242 sin alfa) y `capturas_qa_windows\`.
  - `Actualizacion Noches 3 y 4 2026-12-11\`: informe, compilaciones y presentación de la 0.1.17.
  - `Pruebas PR*` y `README_PARA_IAS\`: QA de cada PR y guías para agentes.
- **Android SDK:** `D:\Android\Sdk`. adb en `D:\Android\Sdk\platform-tools\adb.exe` y emulador en `D:\Android\Sdk\emulator\emulator.exe`; los AVD están en `D:\Android\avd`.
  - Los AVD `FiveNightsESCOM_*` se borraron el 12 dic 2026 para liberar espacio. Una prueba nueva necesita crear otro AVD.
  - En esa PC hay AVD de otros proyectos (AUTECH, EduTycoon, Salones UAM): antes de enviar nada, comprobar `adb -s <serie> emu avd name` y no tocarlos.
  - Con el juego en un emulador horizontal de 1600×720, la pantalla está en x = 160 + x del juego. Ctrl+Shift+N necesita `input keycombination -t 600`.
- **Llave de carga de Android:** `C:\Users\gabri\.android\keystores\five-nights-at-escom-upload.jks`, alias `upload-five-nights-at-escom`. La contraseña la escribe sólo el propietario.
- **Progreso del juego en Windows:** `%LOCALAPPDATA%\Five_Nights_at_ESCOM\progreso.ini`. Respaldar antes de una prueba y restaurarlo después.
- **Lecciones de QA automatizada en Windows:**
  - Con el control del escritorio activo, una tecla Esc detiene al agente: pausar con P.
  - Si GameMaker avisa «Directorio del proyecto modificado», elegir «Recargar», nunca «Guardar».
  - Al cerrar el IDE, revertir lo que reescribe (`IDEVersion` en el `.yyp`, `.resource_order`, `fnt_Privacidad.yy`, la versión de `options_android.yy`).
  - Los mensajes de commit desde PowerShell deben ir en un archivo UTF-8 sin BOM con `git commit -F`.
