if (visible_pasos <= 0) exit;
if (variable_global_exists("game_paused") && global.game_paused) exit;
if (variable_global_exists("EnergyBlackout") && global.EnergyBlackout) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _s = min(_gw / 1280, _gh / 720);
var _ox = (_gw - 1280 * _s) / 2;
var _oy = (_gh - 720 * _s) / 2;

// Alinea el corte recto de cada cuadro al borde de la pantalla (con 10 px extra para que el temblor no lo despegue).
var _bx = 0;
var _by = 0;
switch (cuadro) {
    case 0: _bx = 98;  _by = 0;   break; // derecha
    case 1: _bx = 0;   _by = -73; break; // arriba
    case 2: _bx = -12; _by = 10;  break; // abajo a la izquierda
}

var _dx = irandom_range(-10, 10);
var _dy = irandom_range(-10, 10);
draw_sprite_ext(spr_Asomado, cuadro, _ox + (_bx + _dx) * _s, _oy + (_by + _dy) * _s, _s, _s, 0, c_white, 1);
