if (global.Noche >= 2) {
    instance_create_layer(8, 936, "Cam01", obj_Intruso);
}

if (global.Noche == 3) {
    if (!instance_exists(obj_Operadora)) {
        instance_create_layer(8, 936, "Cam01", obj_Operadora);
    }
}
