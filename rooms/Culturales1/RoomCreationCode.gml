if (global.Noche >= 2) {
    instance_create_layer(8, 936, "Cam01", obj_Intruso);
}

if (global.Noche == 3) {
    if (!instance_exists(obj_Operadora)) {
        instance_create_layer(8, 936, "Cam01", obj_Operadora);
    }
    if (!instance_exists(obj_Aturdimiento)) {
        instance_create_layer(0, 0, "Instances", obj_Aturdimiento);
    }
}
