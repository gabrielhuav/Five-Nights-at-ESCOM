// Susto de aturdimiento (solo Noche 3): cada 45 a 90 s la Operadora se asoma medio segundo
// con temblor y snd_Aturdido, y bloquea la apertura de camaras durante 3 s.
// Prueba: true lo dispara cada 10 s. Regresar a false antes de subir.
#macro ATURDIMIENTO_PRUEBA false

if (!variable_global_exists("Noche") || global.Noche != 3) {
    instance_destroy();
    exit;
}

image_speed = 0;

SEG = game_get_speed(gamespeed_fps);
cuadro = 0;
visible_pasos = 0;
bloqueo_pasos = 0;
global.AturdidoCamaras = false;

programar = function() {
    return SEG * (ATURDIMIENTO_PRUEBA ? 10 : irandom_range(45, 90));
};

espera = programar();
