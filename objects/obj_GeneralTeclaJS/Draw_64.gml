var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _s = min(_gw / 1280, _gh / 720);
var _old_colour = draw_get_colour();
var _old_alpha = draw_get_alpha();
var _old_font = draw_get_font();
var _old_halign = draw_get_halign();
var _old_valign = draw_get_valign();

draw_set_alpha(1);
draw_set_colour(c_black);
draw_rectangle(0, 0, _gw, _gh, false);

var _age = clamp(scare_age / max(1, scare_frames), 0, 1);
var _face_size = show_game_over ? 355 : lerp(210, 920, min(1, _age * 3));
var _photo = spr_GeneralTeclaScreamer;
var _zoom = _face_size * _s / max(sprite_get_width(_photo), sprite_get_height(_photo));
var _shake = show_game_over ? 0 : sin(scare_age * 1.63) * (1 - _age) * 19 * _s;
var _x = _gw / 2 + _shake;
var _y = _gh / 2 + (show_game_over ? -62 * _s : cos(scare_age * 1.3) * _shake);
draw_sprite_ext(_photo, 0, _x, _y, _zoom, _zoom, 0,
    show_game_over ? make_colour_rgb(150, 135, 135) : c_white, 1);

if (show_game_over) {
    draw_set_font(fnt_Privacidad);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_colour(c_white);
    draw_text_transformed(_gw / 2, _gh / 2 + 160 * _s, "GAME OVER", 2.55 * _s, 2.55 * _s, 0);
    draw_set_colour(make_colour_rgb(220, 173, 164));
    draw_text_transformed(_gw / 2, _gh / 2 + 214 * _s, "General Tecla salió de la caja", 1.15 * _s, 1.15 * _s, 0);
}

draw_set_colour(_old_colour);
draw_set_alpha(_old_alpha);
draw_set_font(_old_font);
draw_set_halign(_old_halign);
draw_set_valign(_old_valign);
