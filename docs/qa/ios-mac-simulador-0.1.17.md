# QA de iOS en la Mac: simulador (`0.1.17`)

Fecha: 17 de diciembre de 2026.

Código probado: `main` en `0395792` (PR #26), sin cambios en los archivos del juego. Es el mismo árbol de juego que el QA de preparación iOS (`docs/qa/preparacion-ios-0.1.17.md`).

Game tree SHA-256: `026196dd5743850f419b7b9b45135001d69831d3ab9346bbec64ac299cbe6358`

## Entorno

- Mac con macOS 27.2 (Apple silicon) y Xcode 27.3 (27C47), SDK iOS 27.3.
- GameMaker LTS 2026: IDE 2026.1.1.34 y runtime 2026.1.1.30, las mismas versiones que en Windows. Instalador oficial `GameMaker-2026.1.1.34.pkg`, firmado por YoYo Games Ltd y notarizado por Apple. El módulo `ios` del runtime se instaló con Igor y la licencia de la cuenta del propietario.
- Simulador: iPhone 17 con iOS 27.0, en horizontal. No se usó un iPhone físico ni el Team ID: no hubo firma con la cuenta de Apple ni subida a TestFlight o App Store Connect.

## Compilación

1. Igor (`ios Run`, runtime VM, configuración `Default`) compiló los recursos y generó el proyecto de Xcode `Five_Nights_at_ESCOM.xcodeproj`, con bundle `ovh.gabrielhuav.fivenightsatescom`, versión `0.1.17`, build `1` y `DEVELOPMENT_TEAM` vacío.
2. `xcodebuild` para `iphonesimulator`, `Debug`, sin firma (`CODE_SIGNING_ALLOWED=NO`).
   - Con el mínimo del proyecto (`option_ios_min_version` = `13.0`), Xcode 27.3 rechaza la compilación: sólo admite iOS 15.0 a 27.3.
   - Con `IPHONEOS_DEPLOYMENT_TARGET=15.0` en la línea de comandos, la compilación terminó sin errores (`BUILD SUCCEEDED`).
3. El `Info.plist` resultante declara `MinimumOSVersion` 15.0, sólo horizontal (`LandscapeLeft` y `LandscapeRight`), `UIRequiresFullScreen` y la barra de estado oculta. El `options.ini` del juego lleva `iosHomeIndicatorDefer=1`.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-IOSMAC-BUILD-01 | PASS | Igor 2026.1.1.30 + Xcode 27.3 | Recursos compilados y proyecto de Xcode generado. `xcodebuild` para el simulador terminó con `BUILD SUCCEEDED` al fijar el mínimo en iOS 15.0. |
| QA-IOSMAC-MINOS-01 | PASS | Xcode 27.3 | Hallazgo: con `option_ios_min_version` 13.0, Xcode 27.3 rechaza la compilación («supported deployment target versions is 15.0 to 27.3.x»). Hay que subir el mínimo a 15.0 antes de archivar para App Store. Se propone en un PR aparte. |
| QA-IOSMAC-MENU-01 | PASS | Simulador iPhone 17, iOS 27.0 | El juego arranca en horizontal. El menú muestra Nuevo Juego, Continuar, Opciones, Privacidad y `v0.1.17`, sin «Salir» (IOS_01). |
| QA-IOSMAC-PRIV-01 | PASS | Simulador iPhone 17, iOS 27.0 | Privacidad, página 1: aviso de la 0.1.17 del 12 dic 2026, con el guardado local «en el contenedor de la app en tu dispositivo iOS» (IOS_02). |
| QA-IOSMAC-PRIV-02 | PASS | Simulador iPhone 17, iOS 27.0 | Privacidad, página 2: correo de soporte, App Store y TestFlight, Apple ID y clasificación del App Store (IOS_03). «Volver al menú» regresa al menú. |
| QA-IOSMAC-OPT-01 | PASS | Simulador iPhone 17, iOS 27.0 | Opciones abre al tacto. «−» baja Música a 90 % (IOS_04), «+» la devuelve a 100 %, y el ajuste se guarda en `Documents/progreso.ini` del contenedor de la app. |
| QA-IOSMAC-N1-01 | PASS | Simulador iPhone 17, iOS 27.0 | Nuevo Juego: periódico y Noche 1 en la oficina, con 10 PM, pausa, batería y barra de cámaras (IOS_05). |
| QA-IOSMAC-PAUSE-01 | PASS | Simulador iPhone 17, iOS 27.0 | La pausa dice «Toca Reanudar para continuar», sin «ESC / P» (IOS_06). Reanudar vuelve a la partida y «Salir al Menú» regresa al menú. |
| QA-IOSMAC-CAM-01 | PASS | Simulador iPhone 17, iOS 27.0 | Tocar la barra azul abre las cámaras: 19 botones y mapa. CAM 05 se marca en verde y su punto del mapa se enciende (IOS_07). Otro toque las baja. El primer toque, justo al reanudar desde la pausa, no las abrió; el segundo sí. |
| QA-IOSMAC-HOME-01 | PASS | Proyecto generado | `iosHomeIndicatorDefer=1` en `options.ini`. El simulador no permite comprobar si el gesto de inicio se difiere en el borde inferior: eso requiere un iPhone físico. |
| QA-IOSMAC-GO-01 | PASS | Simulador iPhone 17, iOS 27.0 | Sin defender la oficina, Prismoso termina la partida: «¡Fin de la Partida! ¡Prismoso te ha baleado!» (IOS_08). |
| QA-IOSMAC-VIDEO-01 | PASS | Registro del simulador | En el susto, el registro de la app muestra `playing asset …/games/vd_psjs1.mp4` y la creación del `AVPlayer` y su `AVPlayerItem`, sin errores. No hay captura del video en pantalla. |
| QA-IOSMAC-N2-01 | PASS | Simulador iPhone 17, iOS 27.0 | Con `noche_ganada = 1` en `progreso.ini`, el menú habilita «Continuar (Noche 2)» y carga la oficina compartida Culturales1 (IOS_09). |
| QA-IOSMAC-N3-01 | PASS | Simulador iPhone 17, iOS 27.0 | Con `noche_ganada = 2`, «Continuar (Noche 3)». Al mantener el dedo en el borde derecho, la oficina gira hacia la palanca y la terminal, que dice «SEGURIDAD ESCOM NOCHE 3». |
| QA-IOSMAC-LAS-01 | PASS | Simulador iPhone 17, iOS 27.0 | La palanca enciende el láser: luz verde, rayos en la puerta y terminal en «ACTIVO» (IOS_10). Otro toque lo apaga: luz roja y «APAGADO». |
| QA-IOSMAC-N4-01 | PASS | Simulador iPhone 17, iOS 27.0 | Con `noche_ganada = 3`, el menú muestra «Noche 4» (IOS_11). Abre el aviso «Tenemos un regalo para ti», «Comenzar turno» lleva a la oficina con «Voltear atrás», y mantener «Dar cuerda» sube la caja musical de 97 % a 100 % (IOS_12). |
| QA-IOSMAC-AUDIO-01 | PASS | Registro del simulador | Al arrancar, el audio de GameMaker (`Audio_Init`) y la sesión `AVAudioSessionCategoryPlayback` se inicializan sin errores. No se midió el volumen ni se escuchó el audio de forma controlada. |
| QA-IOSMAC-MG-01 | N/A | Simulador iPhone 17, iOS 27.0 | El minijuego (`rm_MGN1`) sólo aparece al ganar la Noche 1 completa, unos 6 minutos sobreviviendo. No se jugó la noche entera y no se forzó la sala con código de prueba. |
| QA-IOSMAC-SLEEP-01 | N/A | Simulador iPhone 17, iOS 27.0 | El simulador no bloquea ni atenúa la pantalla, así que no se puede comprobar que se mantenga encendida. El código llama a `os_powersave_enable(false)` en `os_ios` (`obj_MM_Empty/Create_0.gml`). Requiere un iPhone físico. |
| QA-IOSMAC-DEVICE-01 | N/A | iPhone físico | No se instaló en el iPhone del propietario: hace falta su Team ID o la firma automática en Xcode. |

## Hallazgos

1. **Versión mínima de iOS.** Xcode 27.3 no acepta 13.0, el mínimo de `options/ios/options_ios.yy`. Sin subirlo a 15.0, no se puede archivar para App Store con esta Mac. El cambio va en un PR aparte, con su propio QA.
2. **Menú antiguo en la transición.** Al tocar Nuevo Juego, la secuencia `sqn_Menu_Night_2` muestra alrededor de un segundo la imagen `spr_MM_Base`. Esa imagen es el menú antiguo, con «Extras», «Salir» y «v1.0» dibujados. Pasa en todas las plataformas y ya existía. En iOS conviene quitarla, porque el revisor podría ver un «Salir» que no existe.
3. **Igor para iOS desde la terminal.** En esta Mac, Igor (`ios Run` y `ios Compile`) elige siempre el iPhone físico emparejado, aunque se le indique el simulador, y ejecuta `xcrun devicectl device uninstall app` del bundle del juego en ese iPhone. El juego nunca se instaló en él y el teléfono estaba bloqueado, así que no hubo nada que borrar, pero no conviene usar Igor así. Además, después de la primera compilación, Igor se cerró varias veces con `System.AccessViolationException` al cargar el proyecto o al procesar el audio. Para las siguientes compilaciones de iOS se recomienda el IDE.

## Evidencias locales

Capturas PNG de 1600 × 736, del simulador, en `~/Documents/Publicacion Five Nights at ESCOM/Pruebas iOS Mac 2026-12-17/capturas/` (`IOS_01` a `IOS_12`), con `indice.md`.

## Herramientas instaladas en la Mac (para liberar espacio)

| Qué | Ruta |
|---|---|
| Instalador descargado | `~/Downloads/GameMaker-LTS-installer/` (466 MB) |
| GameMaker LTS 2026 | `/Applications/GameMaker LTS 2026.app` (834 MB) |
| Runtime, caché y módulos (`ios`, `mac`, `operagx`) | `/Users/Shared/GameMakerStudio2-LTS2026/` |
| Datos de usuario del IDE | `~/Library/Application Support/GameMakerStudio2-LTS2026/` |
| Volcados de errores | `/Users/Shared/GameMakerDumps/` |
| Proyectos de Xcode que genera GameMaker | `~/gamemakerstudio2/` |

Para desinstalar: borrar esas carpetas y ejecutar `pkgutil --forget com.yoyogames.gm-lts2026`.
