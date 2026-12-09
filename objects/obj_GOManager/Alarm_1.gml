var l6837E2B6_0 = global.JSBy;
switch(l6837E2B6_0)
{
    case 1:
    case 2:
    case 3:
    case 4:
        layer_sequence_destroy(SecGO);
        if (global.JSBy == 2) {
            sprite_index = spr_IntrusoGO;
        } else if (global.JSBy == 3) {
            sprite_index = spr_GeneralTeclaGO;
        } else if (global.JSBy == 4) {
            sprite_index = spr_Operadora_GO;
        } else {
            sprite_index = spr_PMGO11;
        }
        image_index = 0;
        with(obj_GOStatic) image_alpha = 0.156;
        alarm_set(2, 403);
        break;
}