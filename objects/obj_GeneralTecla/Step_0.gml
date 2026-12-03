if (global.EnergyBlackout) {
        if (audio_is_playing(snd_DarCuerda))
        audio_stop_sound(snd_DarCuerda);
        if (audio_is_playing(snd_CajaMusica))
        audio_stop_sound(snd_CajaMusica); 
        exit; 
    }
  
    if (variable_global_exists("game_paused") && global.game_paused) exit; 
    if (atacando) exit;
  
    // Solo activo cuando la tablet terminó de subir (blockCam == 0) y está en Cam 17
    var _en_su_camara = (global.CameraUp == 1 && global.blockCam == 0 &&    
    global.CamaraActiva == camara_objetivo); 
  
    // Música de la caja solo al ver Cam 17 mientras siga encendida
    if (_en_su_camara && cuerda > 0) {
        if (!audio_is_playing(snd_CajaMusica)) { 
            audio_play_sound(snd_CajaMusica, 0, true);
        } 
    } else {
        if (audio_is_playing(snd_CajaMusica)) {
            audio_stop_sound(snd_CajaMusica);
        }
    }
  
    // Detectar clic/toque mantenido (funciona igual en Windows y Android)
    dando_cuerda = false;
    if (_en_su_camara && device_mouse_check_button(0, mb_left)) {
        var _gw = display_get_gui_width();
        var _gh = display_get_gui_height(); 
        var _s  = min(_gw / 1280, _gh / 720);
        var _ox = (_gw - 1280 * _s) / 2;
        var _oy = (_gh - 720 * _s) / 2;
        var _mx = (device_mouse_x_to_gui(0) - _ox) / _s; 
        var _my = (device_mouse_y_to_gui(0) - _oy) / _s;
  
        if (point_in_rectangle(_mx, _my, btn_x1, btn_y1, btn_x2, btn_y2)) {
            dando_cuerda = true;
        }
    }
  
    // Recargar o descargar cuerda
    if (dando_cuerda) { 
        cuerda = min(cuerda_max, cuerda + vel_recarga);
        contador_ataque = 0;
        if (!audio_is_playing(snd_DarCuerda)) { 
            audio_play_sound(snd_DarCuerda, 0, true);
        }
    } else {
        if (audio_is_playing(snd_DarCuerda)) { 
            audio_stop_sound(snd_DarCuerda);
        } 
        cuerda = max(0, cuerda - vel_descarga);
    }
                                                                            
    // Parpadeo de advertencia (más rápido cuando llega a 0)                
    if (cuerda <= umbral_alerta) {                                          
        parpadeo_timer += 1;
        var _periodo = (cuerda <= 0) ? 10 : 20;
        mostrar_alerta = ((parpadeo_timer div _periodo) mod 2 == 0);        
    } else {
        parpadeo_timer = 0;
        mostrar_alerta = false;
    }
  
    // Si la caja se apaga (0%), inicia el conteo y ataca al jugador        
    if (cuerda <= 0) {
        contador_ataque += 1;
        if (contador_ataque >= tiempo_gracia) {
            atacando = true;
            audio_stop_all();
            global.JSBy = 3;
            room_goto(GameOver);
        }
    } else {
        contador_ataque = 0;
    }