# QA de los arreglos de iOS en la Mac (`0.1.17`)

Fecha: 17 de diciembre de 2026.

Corrige los dos hallazgos de `docs/qa/ios-mac-simulador-0.1.17.md`, sobre `main` (`0395792`):

1. **Versión mínima de iOS:** `options/ios/options_ios.yy` pasa `option_ios_min_version` de `13.0` a `15.0`, el mínimo que acepta Xcode 27.3. No cambian el Bundle ID, la versión `0.1.17` ni el build `1`.
2. **Menú antiguo en la transición:** en `spr_MM_Base`, que sólo usa la secuencia `sqn_Menu_Night_2`, se pintaron de negro «Extras», «Salir» y «v1.0», en la imagen y en su capa. Esas zonas eran negras salvo el texto, y sus bordes estaban vacíos. La cara, el título, «Nuevo Juego / Continuar / Opciones» y el crédito de Carlos Adrián Hernández Torres no cambian. Afecta a todas las plataformas.

Game tree SHA-256: `556d7c72b5efdd8360ae7b52053590c28309f49ac90321b67b398fd7ee56031d`

## Entorno

GameMaker LTS 2026 (IDE 2026.1.1.34, runtime 2026.1.1.30 con el módulo `ios`) y Xcode 27.3, en el simulador iPhone 17 con iOS 27.0, en horizontal. Sin firma, sin iPhone físico y sin TestFlight.

Igor sólo terminó con `DOTNET_PROCESSOR_COUNT=1` y `-j=1`. Sin esas opciones, se cerró varias veces con `System.AccessViolationException`. Igual que antes, ejecutó `devicectl device uninstall` contra el iPhone emparejado, que no tiene el juego instalado.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-IOSFIX-BUILD-01 | PASS | Igor 2026.1.1.30 + Xcode 27.3 | El proyecto generado trae `IPHONEOS_DEPLOYMENT_TARGET = 15.0`. `xcodebuild` para el simulador, sin modificar nada en la línea de comandos, terminó con `BUILD SUCCEEDED`. El `Info.plist` declara `MinimumOSVersion` 15.0. |
| QA-IOSFIX-TRANS-01 | PASS | Simulador iPhone 17, iOS 27.0 | Durante la transición de Nuevo Juego se ven el título, «Nuevo Juego», «Continuar», «Opciones», la cara y el crédito, mientras aparece el periódico. Ya no aparecen «Extras», «Salir» ni «v1.0» (IOS_13a y IOS_13b). |
| QA-IOSFIX-SPR-01 | PASS | CoreGraphics (Swift) | La imagen y su capa siguen siendo idénticas, de 1280×720 RGBA. Las zonas pintadas (x 60–300, y 494–620 y x 1150–1280, y 650–720) quedaron sin píxeles con contenido, y fuera de ellas la imagen conserva su contenido. |
| QA-IOSFIX-MENU-01 | PASS | Simulador iPhone 17, iOS 27.0 | La actualización sobre la compilación anterior conserva el progreso: el menú muestra «Continuar (Noche 3)», «Noche 4», Privacidad y `v0.1.17`, sin «Salir». |
| QA-IOSFIX-REG-01 | PASS | Simulador iPhone 17, iOS 27.0 | Regresión: el periódico lleva a la tarjeta «Noche 1 · ¡Sobrevive hasta las 6 AM!», la oficina carga y la barra abre las 19 cámaras con el mapa (IOS_14). |
| QA-IOSFIX-ANDROID-01 | N/A | Android | No se compiló ni se probó Android en esta sesión. Para Android, el único cambio es la imagen de la transición. Conviene revisarlo cuando se prepare la siguiente versión de Android (1018 o mayor). |
| QA-IOSFIX-DEVICE-01 | N/A | iPhone físico | Pendiente de la firma con el Team ID del propietario. |

## Evidencias locales

`~/Documents/Publicacion Five Nights at ESCOM/Pruebas iOS Mac 2026-12-17/capturas/`: `IOS_13_transicion_sin_salir_a.png`, `IOS_13_transicion_sin_salir_b.png` e `IOS_14_regresion_camaras.png`, en `indice.md`.
