# Evidencias de la Noche 4

Capturas de partidas en Windows con GameMaker LTS Runtime 2026.0.0.23. La versión probada corresponde al commit `3a3c7e3`.

| Captura | Qué muestra |
| --- | --- |
| [01 · Menú principal](01-menu.jpg) | El botón **Noche 4** entre **Opciones** y **Salir**. |
| [02 · Tarjeta del regalo](02-tarjeta.jpg) | El aviso al iniciar el turno y el botón para continuar. |
| [03 · Intruso en CAM 01](03-intruso-cam01.jpg) | El Intruso está activo en las cámaras de la Noche 4. |
| [04 · Caja musical](04-caja-musical.jpg) | Al voltear se ve el medidor y el botón para dar cuerda. |
| [05 · General Tecla se asoma](05-general-tecla-carga-baja.jpg) | Con la carga baja, General Tecla emerge por encima del borde de la caja. |
| [06 · Screamer](06-screamer.jpg) | Al agotarse la carga se muestra el acercamiento de General Tecla. |
| [07 · Game Over](07-game-over.jpg) | La pantalla de derrota identifica a General Tecla como la causa. |

Se abrió Noche 4 y se seleccionó CAM 01 para comprobar la presencia del Intruso. En otra partida se volteó hacia la caja y se dejó que la carga bajara hasta cero para comprobar la secuencia de derrota. Las capturas registran el comportamiento visual en Windows.

## Prueba de las alucinaciones

> Desde su integración en main, F8 sólo funciona en la compilación de prueba, con `#macro ALUCINACION_PRUEBA true` en `objects/obj_CajaMusical/Create_0.gml`. Las apariciones aleatorias no cambian.

En Windows, entra a **Noche 4**, pulsa **Comenzar turno** y, con la oficina al frente o una cámara abierta, presiona **F8**. El atajo y las apariciones aleatorias muestran el mismo primer plano espectral con el texto **TE VEO** durante **0.2 segundos**. Para capturarlo, inicia una grabación de pantalla antes de pulsar F8 y pausa en el fotograma de la aparición. El atajo no cambia la carga ni activa el Game Over.

[08 · Alucinación activada con F8](08-alucinacion-f8.jpg). Captura de la primera versión del efecto en Windows, antes del cambio al primer plano espectral.

Prueba manual de la versión `09fca8a` (Windows): se abrió Noche 4, se inició el turno y se pulsó F8. Alexis confirmó que el efecto espectral se mostró correctamente. La captura 08 corresponde a la versión anterior.
