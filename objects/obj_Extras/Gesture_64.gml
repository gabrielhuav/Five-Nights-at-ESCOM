// Global Tap works with mouse and touch even without a sprite hit box.
if (!unlocked) exit;
if (instance_exists(obj_MM_Empty) && obj_MM_Empty.privacy_open) exit;
if (instance_exists(obj_Opciones) && (obj_Opciones.options_open || obj_Opciones.tap_consumed)) exit;

var _mx = event_data[? "guiposX"] * 1280 / display_get_gui_width();
var _my = event_data[? "guiposY"] * 720 / display_get_gui_height();
if (!point_in_rectangle(_mx, _my, night4_button[0], night4_button[1], night4_button[2], night4_button[3])) exit;

audio_stop_sound(snd_MM);
global.Noche = 4;
room_goto(Culturales1);
