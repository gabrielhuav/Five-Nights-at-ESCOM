# QA en iPad (simulador, `0.1.17`)

Fecha: 17 de diciembre de 2026.

El propietario decidió publicar la app como universal, para iPhone y iPad. GameMaker la genera así (`TARGETED_DEVICE_FAMILY = "1,2"`, `UIDeviceFamily` 1 y 2). Esta prueba no cambia archivos del juego.

Game tree SHA-256: `50d4f23499ca99d99cd44fff52757f090e6b8ebc383eeda3a1b504cf3f1bb47b`

## Entorno

- **Simulador:** iPad Pro 13-inch (M5) con iOS 26.5, en horizontal.
- **Compilación:** la de simulador del árbol de `5a29eb3` (Igor 2026.1.1.30 y Xcode 27.3, mínimo iOS 15.0).
- No hubo iPad físico.

## Casos

| Caso | Estado | Entorno | Resultado observado o motivo |
|---|---|---|---|
| QA-IPAD-MENU-01 | PASS | Simulador iPad Pro 13" | El menú llena el ancho de la pantalla 4:3, con franjas negras arriba y abajo. Muestra «Nuevo Juego», «Continuar», «Opciones», Privacidad, el crédito y `v0.1.17`, sin «Salir». |
| QA-IPAD-N1-01 | PASS | Simulador iPad Pro 13" | Nuevo Juego lleva al periódico con las columnas nuevas, de ahí a la tarjeta «Noche 1» y a la oficina a las 10 PM, con la pausa, la batería y la barra de cámaras. |
| QA-IPAD-CAM-01 | PASS | Simulador iPad Pro 13" | La barra abre las 19 cámaras con el mapa. CAM 05 cambia la vista y se marca en verde, y la barra vuelve a cerrar las cámaras. |
| QA-IPAD-PAUSE-01 | PASS | Simulador iPad Pro 13" | El botón de pausa muestra «JUEGO EN PAUSA», con «Reanudar» y «Salir al Menú». |
| QA-IPAD-N3-01 | PASS | Simulador iPad Pro 13" | Con `noche_ganada = 3` aparecen «Continuar (Noche 3)» y «Noche 4». Al mantener el toque en el borde derecho, la vista gira hacia la puerta. Al tocar la palanca, el láser se activa en la puerta, el foco pasa a verde y el monitor muestra «LASER ACTIVO». |
| QA-IPAD-N4-01 | PASS | Simulador iPad Pro 13" | La Noche 4 muestra su introducción y «Comenzar turno» lleva a la oficina. «Voltear atrás» muestra la caja musical, y mantener «Dar cuerda» sube la barra de 94 % a 100 %. |
| QA-IPAD-TAP-01 | PASS | Simulador iPad Pro 13" | Como en el simulador de iPhone, el primer toque tras abrir el juego a veces no responde y el segundo sí. En el iPhone físico el propietario no reportó este efecto. |
| QA-IPAD-DEVICE-01 | N/A | iPad físico | No hay un iPad disponible. |

## Evidencias locales

`~/Documents/Publicacion Five Nights at ESCOM/Capturas App Store iPad 13 2026-12-17/`: las capturas PNG de 2752 × 2064, `subir/` con 6 JPEG sin canal alfa e `indice.md`.
