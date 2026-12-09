// El minijuego solo funciona mientras estado sea 0
if (estado == 0) {

    var movimiento = 0;

    // Movimiento con A, D o flechas
    if (keyboard_check(vk_right) || keyboard_check(ord("D"))) {
        movimiento = 1;
    }

    if (keyboard_check(vk_left) || keyboard_check(ord("A"))) {
        movimiento = -1;
    }

    // Control táctil (Android) o con el ratón: mantener pulsada la mitad
    // derecha de la pantalla para avanzar y la izquierda para retroceder.
    if (device_mouse_check_button(0, mb_left)) {
        if (device_mouse_x_to_gui(0) >= display_get_gui_width() / 2) {
            movimiento = 1;
        } else {
            movimiento = -1;
        }
    }

    // Mover al jugador
    jugador_x += movimiento * vel_jugador;

    // Limitar al jugador dentro de la pantalla
    jugador_x = clamp(jugador_x, 40, ancho_sala - 40);

    // El profesor huye cuando el jugador se acerca
    if (movimiento != 0 && profesor_x < ancho_sala - 50) {
        profesor_x += vel_profesor;
    }

    // Comprobar si el jugador alcanzó al profesor
    if (jugador_x >= profesor_x - 60) {

        if (escenario < 3) {

            // Pasar al siguiente escenario
            escenario += 1;

            // Reiniciar posiciones
            jugador_x = 100;
            profesor_x = 850;

        } else {

            // El jugador alcanzó al profesor en el tercer escenario
            estado = 1;

            // Mostrar screamer durante 90 frames
            alarm[0] = 90;
        }
    }
}