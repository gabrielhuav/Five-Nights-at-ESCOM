if (global.EnergyBlackout || global.game_paused) exit;
var _front_button = !show_card && !rear_view && global.CameraUp == 0 && global.CambioCamara == 0;
var _hallucination = !show_card && !rear_view && hallucination_remaining > 0
    && global.CambioCamara == 0 && hallucination_camera == (global.CameraUp == 1);
if (!show_card && !rear_view && !_front_button && !_hallucination && charge > 25) exit;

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

if (show_card || rear_view) {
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
} else if (rear_view) {
    _rect(0, 0, 1280, 535, make_colour_rgb(30, 34, 32), false, _scale, _ox, _oy);
    _rect(0, 535, 1280, 720, make_colour_rgb(19, 20, 18), false, _scale, _ox, _oy);
    var _emerge = clamp((25 - charge) / 25, 0, 1);
    if (_emerge > 0) {
        var _portrait = spr_GeneralTeclaCaja;
        var _portrait_scale = 320 / sprite_get_width(_portrait);
        var _top = lerp(414, 180, _emerge);
        var _visible_height = min(sprite_get_height(_portrait), (432 - _top) / _portrait_scale);
        draw_sprite_part_ext(_portrait, 0, 0, 0, sprite_get_width(_portrait), _visible_height,
            _ox + 304 * _scale, _oy + _top * _scale,
            _portrait_scale * _scale, _portrait_scale * _scale, c_white, 1);
    }
    _rect(268, 431, 660, 646, make_colour_rgb(83, 56, 41), false, _scale, _ox, _oy);
    _rect(254, 414, 674, 458, make_colour_rgb(130, 100, 65), false, _scale, _ox, _oy);
    _rect(442, 458, 485, 646, make_colour_rgb(151, 43, 40), false, _scale, _ox, _oy);
    _label(640, 160, "CAJA MUSICAL · GENERAL TECLA", 1.45, c_white, _scale, _ox, _oy);
    _label(945, 309, string(ceil(charge)) + "%", 1.45, c_white, _scale, _ox, _oy);
    _rect(760, 350, 1130, 380, c_black, false, _scale, _ox, _oy);
    _rect(760, 350, 760 + 370 * charge / 100, 380, charge <= 25 ? c_red : c_green, false, _scale, _ox, _oy);
    _rect(760, 350, 1130, 380, c_white, true, _scale, _ox, _oy);
    _button(wind_button, winding ? "Dando cuerda..." : "Mantén para dar cuerda", winding ? c_dkgray : c_maroon, _scale, _ox, _oy);
    _button(turn_button, "Volver al frente", c_dkgray, _scale, _ox, _oy);
} else {
    if (_hallucination) {
        var _sprite = spr_TeclaAlucinacion;
        var _life = hallucination_remaining / hallucination_duration;
        var _ghost_size = (hallucination_camera ? 430 : 520) * _scale / sprite_get_height(_sprite);
        var _ghost_x = _ox + hallucination_x * _scale;
        var _ghost_y = _oy + (hallucination_camera ? 337 : 360) * _scale;
        var _ghost_alpha = min(0.94, _life * 2.5);
        // A faint displaced silhouette suggests interference without flashing the screen.
        draw_sprite_ext(_sprite, 0, _ghost_x + 8 * _scale, _ghost_y - 3 * _scale,
            _ghost_size, _ghost_size, 0, make_colour_rgb(114, 144, 164), _ghost_alpha * 0.41);
        draw_sprite_ext(_sprite, 0, _ghost_x, _ghost_y, _ghost_size, _ghost_size, 0,
            make_colour_rgb(189, 202, 213), _ghost_alpha);
    }
    if (_front_button) _button(turn_button, "Voltear atrás", c_dkgray, _scale, _ox, _oy);
    if (charge <= 25) _label(640, 135, "¡La caja musical se está apagando!", 1.05, make_colour_rgb(255, 120, 85), _scale, _ox, _oy);
}

draw_set_colour(_old_colour);
draw_set_alpha(_old_alpha);
draw_set_halign(_old_halign);
draw_set_valign(_old_valign);
draw_set_font(_old_font);
