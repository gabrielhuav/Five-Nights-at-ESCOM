// Ciclo de aparición en una cámara al azar
if (global.EnergyBlackout) {
    exit;
}

camara_pickup = irandom_range(1, 19);
pickup_active = true;
anim_t = 0; // cada aparición empieza el latido desde el mismo punto
apariciones+=1;
alarm[1] = game_get_speed(gamespeed_fps) * duracion_visible;
