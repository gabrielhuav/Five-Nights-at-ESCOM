if (global.EnergyBlackout) exit;

// Si cuerda > 0 muestra la foto con General Tecla; al llegar a 0 se ve spr_Cam17L (mesa vacía)
if (global.CameraUp == 1 && global.CamaraActiva == camara_objetivo &&   
cuerda > 0) {
    draw_sprite(spr_Cam17_Tecla, 0, 8, 936);
}