# QA en iPhone físico (`0.1.17`)

Fecha: 17 de diciembre de 2026.

Instalación de desarrollo en el iPhone del propietario. Esta prueba no cambia archivos del juego.

Game tree SHA-256: `50d4f23499ca99d99cd44fff52757f090e6b8ebc383eeda3a1b504cf3f1bb47b`

## Entorno

- **Teléfono:** iPhone 15 (`iPhone15,4`) del propietario, conectado por cable a la Mac.
- **Compilación:** el proyecto de Xcode lo generó Igor (GameMaker LTS 2026, runtime 2026.1.1.30) a partir del árbol de `5a29eb3`.
- **Xcode 27.3:** se compiló sólo el target del juego, en configuración Debug con SDK `iphoneos`.
- **Firma:** de desarrollo. El equipo lo eligió Claude, a petición del propietario, en *Signing & Capabilities* del proyecto generado, con firma automática, perfil «Xcode Managed Profile» y certificado «Apple Development». El Team ID no se anotó ni se versionó, y `options_ios.yy` sigue con `option_ios_team_id` vacío.
- **Instalación:** con `xcrun devicectl device install app`, y el juego se abrió con `devicectl device process launch`.
- No hubo archivo, TestFlight ni App Store Connect.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-IPHONE-SIGN-01 | PASS | Xcode 27.3 | La firma automática terminó sin errores y la compilación para `iphoneos` dio `BUILD SUCCEEDED`. Bundle ID `ovh.gabrielhuav.fivenightsatescom`, versión `0.1.17`, mínimo iOS 15.0. |
| QA-IPHONE-INSTALL-01 | PASS | iPhone 15 | `devicectl` instaló y abrió el juego sin que hiciera falta confiar manualmente en el perfil. |
| QA-IPHONE-MENU-01 | PASS | iPhone 15 | La captura remota (`IPHONE_01_menu.png`, 2556×1179) muestra el menú a pantalla completa en horizontal, con «Nuevo Juego», «Continuar (Noche 1)», «Opciones», Privacidad, el crédito y `v0.1.17`, sin «Salir». |
| QA-IPHONE-PLAY-01 | PASS | iPhone 15, propietario | El propietario informa que ya lo había probado en su iPhone y que «todo funciona bien»: audio, pantalla encendida durante la noche, indicador de inicio, controles táctiles y minijuego. Claude no observó estas pruebas: es lo que informó el propietario. |

## Nota sobre el micrófono

El `Info.plist` generado incluye `NSMicrophoneUsageDescription` («This app requires microphone access to capture audio input.»), que viene de la plantilla de GameMaker. El juego no usa `audio_start_recording` ni ningún otro grabador, así que nunca pide ese permiso.

Se conserva el texto, porque quitarlo podría provocar el rechazo ITMS-90683 si el motor hace referencia a la API del micrófono. La etiqueta de privacidad «No se recopilan datos» sigue siendo válida.

## Evidencias locales

`~/Documents/Publicacion Five Nights at ESCOM/Pruebas iOS Mac 2026-12-17/capturas/IPHONE_01_menu.png`.
