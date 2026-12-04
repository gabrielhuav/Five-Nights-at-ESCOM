// Seleccionar el fondo correspondiente
switch (escenario) {
    case 1:
        draw_sprite_stretched(
            spr_FondoMG10, 0,
            0, 0, ancho_sala, alto_sala
        );
    break;

    case 2:
        draw_sprite_stretched(
            spr_FondoMG10, 0,
            0, 0, ancho_sala, alto_sala
        );
    break;

    case 3:
        draw_sprite_stretched(
            spr_FondoMG11, 0,
            0, 0, ancho_sala, alto_sala
        );
    break;
}

// Si ya se activó el screamer, dibujarlo
if (estado == 1) {

    draw_sprite_stretched(
        spr_screamerMGN1, 0,
        0, 0, ancho_sala, alto_sala
    );

} else {

    // Dibujar al jugador
    draw_sprite_ext(
        spr_student_MGN1, 0,
        jugador_x, jugador_y,
		0.10, 0.10, 0, c_white, 1
    );

    // Dibujar al profesor
    draw_sprite_ext(
        spr_teacher_MGN1, 0,
        profesor_x, profesor_y,
		0.25,0.25,0,c_white, 1
    );

    // Indicador de escenario
    draw_set_color(c_white);
    draw_text(30, 30, "ESCENARIO " + string(escenario));
}