// Encima de obj_Lugares (1300), debajo de obj_Prismoso17 (300), estatica (100) y pausa (-100)
    depth = 350;
  
    camara_objetivo = 17;
  
    // Detectar noche (con respaldo por si se prueba la sala directo en el IDE)
    var _noche = variable_global_exists("Noche") ? global.Noche : 1;
    // En la Noche 4 (PR #14) la caja de música está detrás del escritorio:
    // la de CAM 17 no participa y la cámara muestra la mesa vacía (spr_Cam17L).
    if (_noche == 4) {
        instance_destroy();
        exit;
    }
    var _fps = game_get_speed(gamespeed_fps);
  
    // La caja de música dura menos conforme avanzan las noches             
    var _duracion_seg = 50;
    switch (_noche) {
        case 1:  _duracion_seg = 50; break;
        case 2:  _duracion_seg = 35; break;
        case 3:  _duracion_seg = 25; break;
        default: _duracion_seg = 20; break;
    }
  
    cuerda_max = 100;
    cuerda = 100;
    vel_descarga = cuerda_max / (_duracion_seg * _fps); 
    vel_recarga  = cuerda_max / (3.0 * _fps); // ~3 segundos en llenarse porcompleto
  
    umbral_alerta = 35;               // Debajo de 35% parpadea el símbolo de precaución 
    tiempo_gracia = _fps * 4;         // 4 segundos en 0% antes del jumpscare
    contador_ataque = 0; 
    atacando = false;
  
    dando_cuerda = false;
    parpadeo_timer = 0; 
    mostrar_alerta = false;
  
    // Botón "DAR CUERDA" en GUI 1280x720 (esquina inferior derecha del visor de cámara)
    btn_x1 = 500;
    btn_y1 = 540;
    btn_x2 = 770; 
    btn_y2 = 635; 