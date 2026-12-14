<p align="center">
  <img src="docs/capturas/readme/01-grafico-ficha-play.png" alt="Five Nights at ESCOM" width="720">


</p>

# Five Nights at ESCOM

Juego de terror y supervivencia hecho en **GameMaker** y ambientado en la ESCOM (IPN). Cuidas la oficina de seguridad de 10 PM a 6 AM: vigilas las cámaras, activas el láser y administras la batería para que no te alcancen.

<p align="center">
  <a href="https://play.google.com/store/apps/details?id=ovh.gabrielhuav.fivenightsatescom"><img alt="Disponible en Google Play" src="https://play.google.com/intl/en_us/badges/static/images/badges/es-419_badge_web_generic.png" height="72"></a>
</p>

Proyecto original (2025) de **Carlos Adrián Hernández Torres**. Este fork lo continúa **Gabriel Hurtado Avilés** ([@gabrielhuav](https://github.com/gabrielhuav)), con el permiso del autor, como proyecto de la materia *Aplicaciones Móviles Nativas* (ESCOM, grupo 7CV4). Los alumnos agregan funciones mediante Pull Requests.

## Google Play

**Estado vigente: 0.1.17 (1017) PUBLICADA en Producción y en Prueba cerrada - Alpha. Envío ID 5: enviado el 12 dic 2026 a las 11:12 a.m. y publicado el 12 dic 2026 a las 11:21 a.m. (Ciudad de México), confirmado directamente en Play Console y visible en la ficha pública de Google Play («Actualización: 12 dic 2026»).** [Registro detallado](docs/publicacion/ACTUALIZACION_0.1.17_2026-12-12.md).

El juego ya está disponible en **Producción** en Google Play (México) y conserva además la pista de **prueba cerrada** (Alpha) para los verificadores del curso.

| | |
|---|---|
| Paquete | `ovh.gabrielhuav.fivenightsatescom` |
| Ficha en Play Store (Producción) | <https://play.google.com/store/apps/details?id=ovh.gabrielhuav.fivenightsatescom> |
| Unirse a la prueba cerrada (Alpha) | <https://play.google.com/apps/testing/ovh.gabrielhuav.fivenightsatescom> |
| Política de privacidad | <https://gabrielhuav.github.io/Five-Nights-at-ESCOM/privacy/> |

Los verificadores inscritos en Alpha también conservan el acceso con la **misma cuenta de Google** registrada en la lista.

### Versiones

| Versión (código) | Commit | Contenido | Estado |
|---|---|---|---|
| 0.1.0 (1000) | [`5808e2c`](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/commit/5808e2cb625a4474795ee57045965a12ba40d076) | Primera versión Android: Noche 1, aviso de privacidad sin conexión, ícono rojo de pixel art y permisos mínimos | Enviada el 24 oct 2026; reemplazada en la prueba cerrada |
| 0.1.1 (1001) | [`0adaaaa`](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/commit/0adaaaab73c1bdc666d347904d1fdbdf3878a52c) | Noche 2 con el Intruso, guardado de progreso y botón **Continuar** | Enviada a revisión el 7 nov 2026; reemplazada |
| 0.1.10 (1010) | [`dcfffa8`](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/commit/dcfffa824b09d1ecdc42e2da3258a515bb17b564) | Opciones, volumen persistente, borrado con confirmación, pausa táctil y correcciones de texto/audio | Publicada en Alpha (14 nov 2026, envío 3) y primer lanzamiento a Producción (21 nov 2026, envío 4) |
| 0.1.17 (1017) | [`1dbd3a7`](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/commit/1dbd3a7) | General Tecla en CAM 17, pila de batería en cámaras, minijuego tras Noche 1, oficina nocturna con palanca del láser y terminal CRT, Noche 3 (Operadora), Noche 4 desbloqueable (`noche_ganada >= 3`) con caja musical trasera y alucinaciones en oficina/cámaras | Publicada en Producción y Alpha el 12 dic 2026 a las 11:21 a.m. (envío 5); visible en Play Store con «Actualización: 12 dic 2026» |

**Estado al 12 dic 2026:** la **0.1.17 (1017)** ya está publicada en **Producción** y **Prueba cerrada - Alpha**, confirmado directamente en Play Console y en la ficha pública de Google Play. [Resultados y límites de las pruebas de 0.1.17](docs/qa/noche4-alucinaciones-desbloqueo-0.1.17.md).

Requiere Android 7.0 (API 24) o posterior; objetivo API 36, ARM64. No tiene anuncios, cuentas, compras ni permisos de red: el progreso se guarda sólo en el dispositivo (`progreso.ini`).

## Capturas

| | |
|---|---|
| ![Menú de la versión 0.1.1 con Continuar](docs/capturas/readme/02-menu-0.1.1-continuar.png) | ![Oficina a las 10 PM](docs/capturas/readme/03-oficina-noche1.png) |
| Menú de la 0.1.1 con **Continuar** habilitado tras superar la Noche 1. | La oficina al comenzar la Noche 1 (10 PM). |
| ![Láser activado](docs/capturas/readme/04-laser-noche1.png) | ![Sistema de cámaras](docs/capturas/readme/05-camaras.png) |
| Control táctil del láser. | Vigilancia: 19 cámaras, mapa y batería. |
| ![El Intruso en las cámaras de la Noche 2](docs/evidencias/entrega1/night2-07-camara-sistema-con-intruso.png) | ![Aviso de privacidad dentro del juego](docs/capturas/readme/06-aviso-privacidad.png) |
| Noche 2: el Intruso en el sistema de cámaras (evidencia del PR #4, Windows). | Aviso de privacidad que funciona sin conexión. |

Todas son capturas reales del juego: Galaxy S22+ durante la prueba de la 0.1.1 (7 nov 2026), recursos de la ficha de Play y evidencia del PR #4. La procedencia de cada imagen está en [docs/capturas/readme/README.md](docs/capturas/readme/README.md).

## Cómo se juega

- **Sobrevive hasta las 6 AM.** El reloj avanza desde las 10 PM; al llegar a las 6 AM ganas la noche.
- **Vigila.** Abre las cámaras y elige entre CAM 01 y CAM 19 para ubicar a los enemigos en el mapa, recoger pilas de batería y vigilar la caja musical en CAM 17.
- **Defiéndete.** Activa la palanca del láser en la oficina nocturna y consulta la terminal CRT en el monitor. Tanto el láser como las cámaras consumen batería.
- **Cuida la batería.** Agotarla desactiva las cámaras y el láser e inicia el apagón, el susto y Game Over.
- **Noche 2, minijuego y General Tecla.** Tras completar la Noche 1 se juega un minijuego interactivo. En Noche 2 se suma el **Intruso** y la caja musical del **General Tecla** en CAM 17.
- **Noche 3 y Noche 4.** Noche 3 incorpora a la **Operadora**, llamadas telefónicas y aturdimiento. Al superar la Noche 3 (`noche_ganada >= 3`), el menú habilita **Noche 4** con vista trasera para dar cuerda a la caja musical y alucinaciones visuales en oficina y cámaras.
- **Opciones y guardado.** Desde **Opciones** puedes ajustar música/efectos o borrar el progreso (ocultando de inmediato «Noche 4»); **Continuar** avanza hasta la noche desbloqueada.

### Controles

| Acción | Android (táctil) y Windows (ratón) | Teclado (sólo Windows, en `main`) |
|---|---|---|
| Abrir o cerrar cámaras | Barra azul inferior o monitor CRT | — |
| Cambiar de cámara / recoger pila / dar cuerda en CAM 17 | Botones CAM 01–19, icono de pila y botón en CAM 17 | — |
| Láser / aturdir / responder llamada | Palanca en la oficina y botones en pantalla | — |
| Vista trasera (Noche 4) | Botones «Voltear atrás», «Mantén para dar cuerda» y «Volver al frente» | — |
| Pausar o reanudar | Botón de pausa (arriba) y «Reanudar» | ESC o P |
| Salir al menú desde la pausa | Botón «Salir al Menú» | — |
| Completar la noche (atajo de prueba) | — | Ctrl + Shift + N |

## Abrir y ejecutar el proyecto

1. Instala **GameMaker LTS 2026** (IDE 2026.0.0.16, runtime 2026.0.0.23).
2. Clona el repositorio:

   ```bash
   git clone https://github.com/gabrielhuav/Five-Nights-at-ESCOM.git
   ```

3. Abre `Five Nights at ESCOM.yyp` en GameMaker.
4. Para una prueba rápida, elige el destino **Windows** y pulsa Run (F5).
5. Para Android, configura en GameMaker el Android SDK (build-tools 36), el NDK 30.0.16248370 y un JDK 21. La compilación que se sube a Play la firma el propietario con su llave de carga: **nunca subas llaves ni contraseñas al repositorio**.

Validación estática (también corre en GitHub Actions; no compila el juego):

```bash
python tools/validate_project.py
```

## Cómo contribuir

- Trabaja en tu fork, en una rama `feature/...`, y abre el PR hacia `main` de **gabrielhuav/Five-Nights-at-ESCOM**, no hacia el repositorio original.
- Guarda los cambios desde el IDE de GameMaker. No reformatees a mano ni con scripts los `.yy`, el `.yyp` o el `.resource_order`: GameMaker escribe comas finales y, en las salas, una instancia por línea. Si se reescriben, aparecen miles de líneas de diferencia y conflictos.
- No crees archivos cuyo nombre sólo cambie en mayúsculas (`LICENCIAS.md` y `licencias.md`): Windows no los distingue.
- Lo que vaya a Android debe funcionar con controles táctiles.
- Documenta las pruebas con evidencias en `docs/` y ejecuta el validador antes de pedir revisión.

## Historial de integración

| Cambio | Autores | Estado |
|---|---|---|
| Juego base: Noche 1, cámaras, láser, batería, victoria y derrota | Carlos Adrián Hernández Torres | Original (2025) |
| [PR #4](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/4): Noche 2, Intruso, guardado y Continuar | Ximena Moreno Noguerón, José Abel Reyes Castellanos, Jonathan Chávez Romero | Integrado el 29 oct 2026; publicado en la 0.1.1 |
| Preparación Android y Google Play (privacidad, ícono, paquete, permisos, firma) | Gabriel Hurtado Avilés | Publicado en 0.1.0 y 0.1.1 |
| [PR #2](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/2): menú de pausa, apagón por batería y atajo Ctrl+Shift+N | Luis Ángel Agustín Fuentes (pausa), Alexis Hernández (apagón y atajo) | Integrado en `main` el 8 nov 2026; publicado desde 0.1.10 |
| [PR #6](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/6): panel de Opciones, volúmenes y pausa táctil | TheMike54, Ian Reyna, Víctor Moreno López | Integrado en `ae1037c`; publicado desde 0.1.10 |
| [PR #15](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/15) y auditoría PR #10: General Tecla en CAM 17 y limpieza | Jonathan CR (`fee60d7`) | Integrado el 8 dic 2026; publicado en 0.1.17 |
| [PR #13](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/13): pila de batería en el sistema de cámaras | José Abel Reyes Castellanos (`AbelHunt3r`, `6324a44`) | Integrado el 8 dic 2026; publicado en 0.1.17 |
| [PR #16](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/16): minijuego tras completar la Noche 1 | Luis Ángel Agustín Fuentes (`luisAgt`, `c98904c`) | Integrado el 9 dic 2026; publicado en 0.1.17 |
| [PR #12](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/12) y [PR #11](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/11): Noche 3 con la Operadora, oficina nocturna, palanca del láser y terminal CRT | Miguel Ángel Rodríguez Candelario (`TheMike54`, `015dedd` y `5f0afd3`) | Integrados el 9–10 dic 2026; publicados en 0.1.17 |
| [PR #20](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/20) (PR #14) y [PR #22](https://github.com/gabrielhuav/Five-Nights-at-ESCOM/pull/22): Noche 4, caja musical trasera, alucinaciones en cámaras y desbloqueo (`noche_ganada >= 3`) | Alexis177 (`b7c56ef`) y Gabriel Hurtado Avilés (`1dbd3a7`) | Integrados el 10–11 dic 2026; publicados en 0.1.17 |

Los detalles de la integración del PR #2 están en [docs/integracion-pr-2.md](docs/integracion-pr-2.md).

### Participantes de la Entrega 1 (Noche 2)

* Chávez Romero Jonathan - 2024630102
* Moreno Noguerón Ximena - 2024630201
* Reyes Castellanos José Abel - 2020311353

## Documentación

| Tema | Archivo |
|---|---|
| Reglas para personas e IAs que trabajen en el repositorio | [AGENTS.md](AGENTS.md) |
| Estado de Google Play y guía de la siguiente actualización | [docs/publicacion/ACTUALIZACION_PLAY_STORE.md](docs/publicacion/ACTUALIZACION_PLAY_STORE.md) |
| Política de privacidad (fuente publicada con GitHub Pages) | [docs/privacy/index.html](docs/privacy/index.html) |
| Créditos y licencias | [AUTHORS.md](AUTHORS.md) · [docs/LICENCIAS.md](docs/LICENCIAS.md) |
| Entrega 1 (Noche 2): idea, pruebas y evidencias | [IDEA](docs/evidencias/entrega1/IDEA.md) · [PRUEBAS](docs/evidencias/entrega1/PRUEBAS.md) · [ENTREGA1](docs/evidencias/entrega1/ENTREGA1.md) |
| PR #2: idea, diseño, arquitectura y pruebas | [Idea](docs/idea.md) · [Diseño](docs/diseno/README.md) · [Arquitectura](docs/arquitectura.md) · [Pruebas](docs/pruebas.md) · [Atajo](docs/pruebas-atajo.md) · [Evidencias](docs/evidencia/entrega-1/README.md) |

## Licencia

El repositorio aún no declara una licencia de código abierto. Consulta [AUTHORS.md](AUTHORS.md) y [docs/LICENCIAS.md](docs/LICENCIAS.md) antes de reutilizar código o recursos.
