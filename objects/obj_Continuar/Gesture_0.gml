// The privacy panel owns menu input while open.
if (instance_exists(obj_MM_Empty) && obj_MM_Empty.privacy_open) exit;
// The options panel owns menu input while open.
if (instance_exists(obj_Opciones) && (obj_Opciones.options_open || obj_Opciones.tap_consumed)) exit;

if (habilitado) {
    audio_stop_sound(snd_MM);
    global.Noche = noche_actual;
    if (noche_actual == 2) {
        // La intro de la Noche 2 lleva después a la oficina compartida.
        room_goto(N2_Inicio);
    } else {
        room_goto(Culturales1);
    }
}
