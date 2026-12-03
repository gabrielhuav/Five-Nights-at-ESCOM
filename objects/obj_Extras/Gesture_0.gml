// Open the independent Night 4 from the existing Extras button.
if (instance_exists(obj_MM_Empty) && obj_MM_Empty.privacy_open) exit;
if (instance_exists(obj_Opciones) && (obj_Opciones.options_open || obj_Opciones.tap_consumed)) exit;

audio_stop_sound(snd_MM);
global.Noche = 4;
room_goto(Culturales1);
