if (pickup_active && global.CameraUp == 1 && global.CamaraActiva == camara_pickup) {
    image_alpha = 1;
} else {
    image_alpha = 0;
}

anim_t += 1 / game_get_speed(gamespeed_fps);
var _onda = sin(anim_t * 2 * pi * 1.5);
image_xscale = escala_base * (1 + 0.08 * _onda);
image_yscale = image_xscale;
brillo = 0.25 + 0.2 * (_onda + 1) / 2;