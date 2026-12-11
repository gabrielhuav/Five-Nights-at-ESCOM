// Keyboard on Windows: ESC or P toggles the pause.
var _key = keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("P"));
var _blackout = variable_global_exists("EnergyBlackout") && global.EnergyBlackout;

if (!global.game_paused) {
    if ((_key || pause_request) && !_blackout) {
        if (instance_exists(obj_CajaMusical)) {
            with (obj_CajaMusical) stop_box_audio();
        }
        global.game_paused = true;
        instance_deactivate_all(true);
		audio_pause_sound(snd_DarCuerda);                                       
		audio_pause_sound(snd_CajaMusica);
    }
} else if (menu_request) {
    // Reactivate before leaving so the room ends with a clean state.
    global.game_paused = false;
    instance_activate_all();
    // Detener toda la música de la noche antes de regresar al lobby
    audio_stop_all();
    room_goto(MenuPrincipal);
} else if (_key || resume_request) {
    global.game_paused = false;
    instance_activate_all();
	audio_resume_sound(snd_DarCuerda);                                      
	audio_resume_sound(snd_CajaMusica);                                     
                                   
}

pause_request = false;
resume_request = false;
menu_request = false;
