// Aviso en pantalla de la pila creada aleatoriamente
if(!pickup_active || global.EnergyBlackout) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _s = min(_gw/1280, _gh/720);
var _ox = (_gw - 1280 * _s) / 2;
var _oy = (_gh - 720 * _s) / 2;

var _seg = ceil(alarm[1] / game_get_speed(gamespeed_fps));

var _x1 = _ox + 240 * _s, _y1 = _oy + 596 * _s;
var _x2 = _ox + 790 * _s, _y2 = _oy +656 * _s;
var _cx = (_x1 + _x2) / 2;

var _old_colour = draw_get_colour();
var _old_alpha = draw_get_alpha();
var _old_halign = draw_get_halign();
var _old_valign = draw_get_valign();
var _old_font = draw_get_font();

draw_set_alpha(0.7);
draw_set_colour(c_black);
draw_rectangle(_x1, _y1, _x2, _y2, false);

var _urgente = (_seg <= 3);
draw_set_alpha(_urgente ? 0.5 + 0.5 * abs(sin(current_time / 150)) : 1);
draw_set_colour(_urgente ? c_red : c_lime);
draw_set_font(fnt_Privacidad);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(_cx, _oy + 614 * _s, "¡Apareció una batería! Encuéntrala en una de las cámaras.",  1.3 * _s, 1.3 * _s, 0);
draw_text_transformed(_cx, _oy + 640 * _s, "Desaparecerá en " + string(_seg) + " s.", 1.3 * _s, 1.3 * _s, 0);

draw_set_colour(_old_colour);
draw_set_alpha(_old_alpha);
draw_set_halign(_old_halign);
draw_set_valign(_old_valign);
draw_set_font(_old_font);