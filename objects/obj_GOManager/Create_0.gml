audio_stop_all();

SecGO = 0;
InstGO = noone;

switch (global.JSBy) {
    case 1:
        instance_create_layer(0, 0, "Estatica", obj_PMJS);
        alarm_set(0, 620);
        break;
    case 2:
        instance_create_layer(0, 0, "Estatica", obj_IntrusoJS);
        alarm_set(0, 150);
        break;
    case 3:
        instance_create_layer(0, 0, "Estatica", obj_GeneralTeclaJS);
        alarm_set(0, 150);
        break;
    case 4:
        instance_create_layer(0, 0, "Estatica", obj_OperadoraJS);
        alarm_set(0, 150);
        break;
    case 5:
        // General Tecla de la caja trasera (Noche 4): el susto termina en su propia pantalla de Game Over.
        InstGO = instance_create_depth(0, 0, -5000, obj_GeneralTeclaJS4);
        alarm_set(0, InstGO.scare_frames);
        break;
}
