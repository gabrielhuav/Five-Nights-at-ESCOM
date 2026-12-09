// No corre durante la pausa ni el apagon.
if (variable_global_exists("game_paused") && global.game_paused) exit;

if (variable_global_exists("EnergyBlackout") && global.EnergyBlackout) {
    visible_pasos = 0;
    bloqueo_pasos = 0;
    global.AturdidoCamaras = false;
    exit;
}

if (visible_pasos > 0) {
    visible_pasos -= 1;
}

if (bloqueo_pasos > 0) {
    bloqueo_pasos -= 1;
    if (bloqueo_pasos <= 0) {
        global.AturdidoCamaras = false;
    }
    exit;
}

var _tel_sonando = false;
if (instance_exists(obj_Telefono)) {
    var _f = obj_Telefono.fase;
    _tel_sonando = (_f == FaseTelefono.SONANDO
        || _f == FaseTelefono.TIMBRE_INICIO
        || _f == FaseTelefono.FINAL_CLIC
        || _f == FaseTelefono.FINAL);
}

if (espera > 0) {
    espera -= 1;
}

if (espera <= 0 && !_tel_sonando) {
    cuadro = irandom(sprite_get_number(spr_Asomado) - 1);
    visible_pasos = round(SEG * 0.5);
    bloqueo_pasos = SEG * 3;
    global.AturdidoCamaras = true;
    audio_play_sound(snd_Aturdido, 0, false);
    espera = programar();
}
