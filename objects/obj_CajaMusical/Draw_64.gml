if (!defeat_screen && (global.EnergyBlackout || global.game_paused)) exit;
var _front_button = !defeat_screen && !show_card && !rear_view && global.CameraUp == 0 && global.CambioCamara == 0;
if (!defeat_screen && !show_card && !rear_view && !_front_button && charge > 25) exit;

var _layout = layout();
var _scale = _layout[0], _ox = _layout[1], _oy = _layout[2];
var _old_colour = draw_get_colour();
var _old_alpha = draw_get_alpha();
var _old_halign = draw_get_halign();
var _old_valign = draw_get_valign();
var _old_font = draw_get_font();

var _rect = function(_x1, _y1, _x2, _y2, _colour, _outline, _s, _left, _top) {
    draw_set_colour(_colour);
    draw_rectangle(_left + _x1 * _s, _top + _y1 * _s, _left + _x2 * _s, _top + _y2 * _s, _outline);
};
var _label = function(_x, _y, _message, _size, _colour, _s, _left, _top) {
    draw_set_colour(_colour);
    draw_text_transformed(_left + _x * _s, _top + _y * _s, _message, _size * _s, _size * _s, 0);
};
var _button = function(_bounds, _message, _colour, _s, _left, _top) {
    var _x1 = _left + _bounds[0] * _s, _y1 = _top + _bounds[1] * _s;
    var _x2 = _left + _bounds[2] * _s, _y2 = _top + _bounds[3] * _s;
    draw_set_colour(_colour);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_colour(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, true);
    draw_text_transformed((_x1 + _x2) / 2, (_y1 + _y2) / 2, _message, 1.05 * _s, 1.05 * _s, 0);
};

draw_set_alpha(1);
draw_set_font(fnt_Privacidad);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (show_card || rear_view || defeat_screen) {
    draw_set_colour(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
}

if (show_card) {
    _rect(210, 140, 1070, 605, make_colour_rgb(35, 30, 30), false, _scale, _ox, _oy);
    _rect(210, 140, 1070, 605, make_colour_rgb(180, 143, 97), true, _scale, _ox, _oy);
    _label(640, 187, "NOCHE 4", 1.05, c_white, _scale, _ox, _oy);
    _label(640, 259, "Tenemos un regalo para ti", 1.8, c_white, _scale, _ox, _oy);
    _label(640, 341, "Solo voltea para verlo. Pero cuidado: es peligroso.", 1.0, c_white, _scale, _ox, _oy);
    _label(640, 390, "Mantén presionado Dar cuerda para que siga sonando.", 0.95, c_white, _scale, _ox, _oy);
    _button(card_button, "Comenzar turno", c_maroon, _scale, _ox, _oy);
} else if (rear_view || defeat_screen) {
    _rect(0, 0, 1280, 535, make_colour_rgb(30, 34, 32), false, _scale, _ox, _oy);
    _rect(0, 535, 1280, 720, make_colour_rgb(19, 20, 18), false, _scale, _ox, _oy);
    var _emerge = defeat_screen ? 1 : clamp((25 - charge) / 25, 0, 1);
    var _head = 430 - 210 * _emerge;
    // Placeholder until the original animatronic image is supplied.
    if (_emerge > 0) {
        draw_set_colour(make_colour_rgb(13, 12, 13));
        draw_ellipse(_ox + 377 * _scale, _oy + _head * _scale,
            _ox + 549 * _scale, _oy + (_head + 220) * _scale, false);
        draw_set_colour(make_colour_rgb(240, 92, 56));
        draw_circle(_ox + 435 * _scale, _oy + (_head + 76) * _scale, 7 * _scale, false);
        draw_circle(_ox + 491 * _scale, _oy + (_head + 76) * _scale, 7 * _scale, false);
    }
    _rect(268, 431, 660, 646, make_colour_rgb(83, 56, 41), false, _scale, _ox, _oy);
    _rect(254, 414, 674, 458, make_colour_rgb(130, 100, 65), false, _scale, _ox, _oy);
    _rect(442, 458, 485, 646, make_colour_rgb(151, 43, 40), false, _scale, _ox, _oy);
    if (defeat_screen) {
        _label(640, 150, "LA CAJA DEJÓ DE SONAR", 1.45, c_white, _scale, _ox, _oy);
        _label(640, 680, "FIN DEL TURNO", 1.1, c_white, _scale, _ox, _oy);
    } else {
        _label(640, 160, "CAJA MUSICAL", 1.45, c_white, _scale, _ox, _oy);
        _label(945, 309, string(ceil(charge)) + "%", 1.45, c_white, _scale, _ox, _oy);
        _rect(760, 350, 1130, 380, c_black, false, _scale, _ox, _oy);
        _rect(760, 350, 760 + 370 * charge / 100, 380, charge <= 25 ? c_red : c_green, false, _scale, _ox, _oy);
        _rect(760, 350, 1130, 380, c_white, true, _scale, _ox, _oy);
        _button(wind_button, winding ? "Dando cuerda..." : "Mantén para dar cuerda", winding ? c_dkgray : c_maroon, _scale, _ox, _oy);
        _button(turn_button, "Volver al frente", c_dkgray, _scale, _ox, _oy);
    }
} else {
    if (_front_button) _button(turn_button, "Voltear atrás", c_dkgray, _scale, _ox, _oy);
    if (charge <= 25) _label(640, 135, "¡La caja musical se está apagando!", 1.05, make_colour_rgb(255, 120, 85), _scale, _ox, _oy);
}

draw_set_colour(_old_colour);
draw_set_alpha(_old_alpha);
draw_set_halign(_old_halign);
draw_set_valign(_old_valign);
draw_set_font(_old_font);
