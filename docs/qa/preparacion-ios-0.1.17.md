# QA de preparaciÃ³n iOS / App Store (`0.1.17`)

Fecha: 12 de diciembre de 2026.

CÃ³digo evaluado en la rama `feat/ios-appstore-prep` (base `origin/main` `1f4377b`):

1. `objects/obj_Salir` (`Create_0.gml`, `Gesture_0.gml`, `obj_Salir.yy`): destruye el botÃ³n Â«SalirÂ» en `os_ios` y bloquea su gesto (manteniendo su funcionamiento en Windows y Android).
2. `objects/obj_MM_Empty/Create_0.gml`: amplÃ­a `os_powersave_enable(false)` a `os_android || os_ios`.
3. `objects/obj_MM_Empty/Draw_64.gml`: adapta el aviso interno de Privacidad cuando `os_type == os_ios` (iOS, App Store / TestFlight, Apple ID) conservando intacto el texto de Android/Google Play en otras plataformas.
4. `objects/obj_pauseManager/Draw_64.gml`: oculta la indicaciÃ³n `"ESC / P"` en `os_ios`.
5. `options/ios/`: configuraciÃ³n de `options_ios.yy` (`ovh.gabrielhuav.fivenightsatescom`, `0.1.17.0`, build `1`, sÃ³lo horizontal, `devices: 0`, `defer_home_indicator: true`, mÃ­nimo iOS `13.0`), `18` Ã­conos PNG `RGB` sin canal alfa y `2` `LaunchScreen` `RGB`.

Game tree SHA-256: `026196dd5743850f419b7b9b45135001d69831d3ab9346bbec64ac299cbe6358`

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-IOS-STRUCT-01 | PASS | Python, `tools/validate_project.py` | ValidÃ³ 358 recursos, eventos de objetos (incluido `obj_Salir/Create_0.gml`), orden de salas y ausencia de marcadores de conflicto. |
| QA-IOS-ASSETS-01 | PASS | Python/Pillow (`options/ios/`) | Verificadas las 20 referencias PNG en `options_ios.yy`: todas existen, tienen dimensiones exactas (`18` Ã­conos + `2` LaunchScreens) y modo `RGB` puro sin canal alfa. |
| QA-WIN-COMP-01 | PASS | `Igor.exe` (`runtime 2026.1.1.30`) | CompilaciÃ³n de prueba Windows VM (`Five Nights at ESCOM.exe` + `data.win`) completada sin errores GML sobre `C:\dev\fnae-ios`. |
| QA-WIN-MENU-01 | PASS | Windows VM (`QaGame.cs`) | `WIN_01_menu_salir_visible.png`: menÃº `v0.1.17.0` muestra Â«SalirÂ» correctamente en `os_windows` (`obj_Salir` no se destruye). |
| QA-WIN-PRIV-01 | PASS | Windows VM (`QaGame.cs`) | `WIN_02_privacidad_p1.png` y `WIN_03_privacidad_p2.png`: pÃ¡ginas 1 y 2 de Privacidad renderizan sin regresiÃ³n con el texto estÃ¡ndar no-iOS. |
| QA-WIN-PAUSE-01 | PASS | Windows VM (`QaGame.cs`) | `WIN_04_pausa.png` y `WIN_05_regreso_menu.png`: en Noche 1, `P` abre Â«JUEGO EN PAUSAÂ» con `"Toca Reanudar o presiona ESC / P"` y Â«Salir al MenÃºÂ» regresa al menÃº principal. |
| QA-WIN-SAVE-01 | PASS | Windows VM | `progreso.ini` original restaurado con SHA-256 idÃ©ntico (`6CE0EF2B2BE5F70746E16A60826F5D164E1925EB149690C04439485C2F6470C0`). |
| QA-IOS-XCODE-01 | N/A | Host Windows | CompilaciÃ³n en Xcode, prueba en simulador/iPhone fÃ­sico (ocultamiento real de `obj_Salir`, `os_ios` en Privacidad/Pausa y barra Home diferida) pendiente de ejecutarse en la Mac del propietario con su `Team ID`. |

## Evidencias locales

- Capturas Windows VM en `C:\Users\gabri\Downloads\1151055 Administracion\Publicacion Five Nights at ESCOM\Preparacion iOS App Store 2026-12-12\capturas_qa_windows\` (`WIN_01` a `WIN_05`).
