if (!unlocked) exit;
if (instance_exists(obj_MM_Empty) && obj_MM_Empty.privacy_open) exit;
if (instance_exists(obj_Opciones) && obj_Opciones.options_open) exit;

var _sx = display_get_gui_width() / 1280;
var _sy = display_get_gui_height() / 720;
var _old_font = draw_get_font();
var _old_colour = draw_get_colour();
var _old_alpha = draw_get_alpha();
var _old_halign = draw_get_halign();
var _old_valign = draw_get_valign();

draw_set_font(fnt_Privacidad);
draw_set_colour(c_white);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_text_transformed((night4_button[0] + 6) * _sx,
    (night4_button[1] + night4_button[3]) * _sy / 2, "Noche 4", 2.15 * _sx, 2.15 * _sy, 0);

draw_set_font(_old_font);
draw_set_colour(_old_colour);
draw_set_alpha(_old_alpha);
draw_set_halign(_old_halign);
draw_set_valign(_old_valign);
