# QA del periódico sin texto de terceros (`0.1.17`)

Fecha: 17 de diciembre de 2026.

Esta revisión se hizo al preparar las capturas para la App Store.

## Hallazgo

`spr_Periodico` (la pantalla «¡Se solicita ayuda!» de Nuevo Juego) tenía de fondo columnas de un texto en inglés que no es del proyecto. Ese texto, desenfocado pero legible, menciona a «Freddy, Bonnie, Chica» y otros personajes de Five Nights at Freddy's. Apple revisa el uso de propiedad intelectual ajena.

## Cambio

- En la imagen y en su capa, se borraron las ocho columnas de fondo con un máximo morfológico y un desenfoque, aplicados sólo dentro de esas columnas.
- En su lugar se escribieron columnas nuevas en español con noticias ficticias de ESCOM, en tipografía mecanográfica y con un desenfoque parecido al original.
- No cambian el anuncio central («¡Se solicita ayuda!», la foto, el texto del anuncio y «CelebraDDOS»), el papel, la viñeta ni las franjas negras.
- El cambio afecta a todas las plataformas.

Game tree SHA-256: `50d4f23499ca99d99cd44fff52757f090e6b8ebc383eeda3a1b504cf3f1bb47b`

## Entorno

GameMaker LTS 2026 (IDE 2026.1.1.34, runtime 2026.1.1.30, módulo `ios`) y Xcode 27.3. Simulador iPhone 17 Pro Max (iOS 26.5), en horizontal. Sin firma ni iPhone físico.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-IOSPER-IMG-01 | PASS | CoreGraphics / CoreImage (Swift) | La imagen y su capa siguen siendo idénticas, de 1280×720 RGBA. Con zoom, no queda ningún rastro legible del texto en inglés, y el texto nuevo se lee en español. |
| QA-IOSPER-BUILD-01 | PASS | Igor 2026.1.1.30 + Xcode 27.3 | La compilación del simulador terminó con `BUILD SUCCEEDED`, con `IPHONEOS_DEPLOYMENT_TARGET = 15.0`. |
| QA-IOSPER-GAME-01 | PASS | Simulador iPhone 17 Pro Max | Nuevo Juego muestra el periódico con las columnas nuevas, y el anuncio central queda igual. Captura `APPSTORE_02_periodico.png` de 2868×1320. |
| QA-IOSPER-MENU-01 | PASS | Simulador iPhone 17 Pro Max | El menú se ve como antes, con el progreso guardado: «Continuar (Noche 3)», «Noche 4», Privacidad y `v0.1.17`. |
| QA-IOSPER-ANDROID-01 | N/A | Android | No se compiló Android en esta sesión. Para Android, el único cambio es esta imagen. |

## Evidencias locales

`~/Documents/Publicacion Five Nights at ESCOM/Capturas App Store 6.9 2026-12-17/`: `APPSTORE_02_periodico.png` y `subir/07_periodico.jpg`.
