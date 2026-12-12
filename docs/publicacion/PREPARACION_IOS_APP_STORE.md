# Preparación de *Five Nights at ESCOM* para iOS y App Store

Registro de la preparación inicial de código, íconos y configuración de GameMaker LTS 2026 para exportar a **iPhone (iOS)** y publicar en **App Store Connect** desde una Mac.

---

## 1. Cambios aplicados en el proyecto

### Código GML (`objects/`)
1. **Ocultamiento del botón «Salir» en iOS (`obj_Salir/Create_0.gml`, `Gesture_0.gml`, `obj_Salir.yy`):**
   - Cumple las guías de interfaz de Apple (que no permiten botones para cerrar la aplicación con `game_end()`).
   - En iOS (`os_type == os_ios`), `obj_Salir` se destruye al entrar al menú y su gesto queda bloqueado. En Windows y Android no cambia su comportamiento.
2. **Pantalla activa en iOS (`obj_MM_Empty/Create_0.gml`):**
   - Amplía `os_powersave_enable(false)` a `os_type == os_android || os_type == os_ios` para evitar que la pantalla del iPhone se apague durante una noche sin toques frecuentes.
3. **Aviso interno de privacidad adaptado (`obj_MM_Empty/Draw_64.gml`):**
   - Cuando `os_type == os_ios`, adapta el texto del aviso para referirse a iOS, App Store / TestFlight y Apple ID, evitando menciones a Android o Google Play (Guideline 2.3.10).
   - Cuando `os_type != os_ios`, mantiene intacto el texto de Android/Google Play.
4. **Indicación de pausa táctil (`obj_pauseManager/Draw_64.gml`):**
   - Cuando `os_type == os_ios`, muestra `"Toca Reanudar para continuar"` en lugar de mencionar `"ESC / P"`.

### Opciones de plataforma y recursos (`options/ios/`)
- **Bundle ID:** `ovh.gabrielhuav.fivenightsatescom` (`option_ios_bundle_name`).
- **Nombre visible:** `Five Nights at ESCOM` (`option_ios_display_name`).
- **Versión y compilación:** `0.1.17.0` (`GM_version == "0.1.17"`) y `option_ios_build_number: 1`.
- **Orientación:** únicamente horizontal (`option_ios_orientation_landscape: true`, `option_ios_orientation_landscape_flipped: true`, vertical desactivado).
- **Dispositivos:** `option_ios_devices: 0` (iPhone; se ejecuta también en iPad en modo compatibilidad y evita rechazos por bandas negras en relación 4:3 de iPad, además de simplificar las capturas de App Store Connect a sólo iPhone).
- **Indicador de inicio (`Home Indicator`):** `option_ios_defer_home_indicator: true`, evitando que un toque en la barra azul inferior de cámaras cierre o minimice accidentalmente el juego.
- **Versión mínima de iOS:** `13.0` (`option_ios_min_version`) y página de textura `4096x4096`.
- **`option_ios_team_id`:** se deja vacío (`""`) en Git para que el propietario introduzca su `Team ID` localmente en GameMaker o Xcode.
- **Íconos (`18` PNG en modo `RGB` puro sin canal alfa):** generados desde `iconos_alternativas/alternativa_4_original.png` (el mismo ícono rojo pixel art elegido por el propietario) en todas las medidas requeridas (`1024×1024`, `180`, `167`, `152`, `120`, `87`, `80`, `76`, `60`, `58`, `40`, `29`, `20`).
- **Pantallas de arranque (`LaunchScreen`):** `launchscreen-landscape.png` (`1920×1080` RGB) y `launchscreen.png` (`1080×1920` RGB) con fondo negro `#000000` e ícono centrado.

---

## 2. Flujo exacto para compilar y publicar desde la Mac

1. **Clonar o actualizar el repositorio en la Mac:**
   ```bash
   git clone https://github.com/gabrielhuav/Five-Nights-at-ESCOM.git
   cd Five-Nights-at-ESCOM
   python3 tools/validate_project.py
   ```
2. **Abrir en GameMaker LTS 2026 (macOS) y configurar firma local:**
   - Abrir `Five Nights at ESCOM.yyp`.
   - En **Asset Browser > Options > iOS > General**, escribir tu **Team ID** de Apple Developer (sin subir certificados privados al repositorio; o usar firma automática en Xcode al generar el proyecto).
   - Seleccionar destino **iOS** (VM o YYC, `Default`).
3. **Probar primero en Simulador o iPhone conectado por USB:**
   - Compilar con **Run** hacia el iPhone o simulador en landscape.
   - Comprobar directamente:
     - Que el botón **Salir** no aparece en el menú principal.
     - Que **Privacidad** muestra el texto adaptado para iOS/App Store (páginas 1 y 2).
     - Que **Opciones**, **Nuevo Juego**, barra inferior de cámaras (con el indicador Home diferido), láser, minijuego, audio y video `vd_PSJS1.mp4` funcionan en pantalla táctil.
     - Que la pantalla no se atenúa ni bloquea automáticamente durante una noche.
4. **Exportar proyecto de Xcode / generar `.ipa` (`Create Executable > Final / Archive`):**
   - Desde Xcode (`Product > Archive`), confirmar Bundle ID `ovh.gabrielhuav.fivenightsatescom`, versión `0.1.17` y Build `1`.
   - Validar con `Distribute App > App Store Connect > Upload` (se recomienda probar primero con un grupo interno en **TestFlight** antes de enviar a App Store Review).
5. **Política de privacidad pública (`docs/privacy/index.html`):**
   - Si Apple revisa la URL `https://gabrielhuav.github.io/Five-Nights-at-ESCOM/privacy/`, asegurarse de haber autorizado la actualización de la rama `prepare/google-play-closed-test` para que GitHub Pages muestre el texto dual Android + iOS.
