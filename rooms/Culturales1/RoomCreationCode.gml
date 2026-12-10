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

// Extras launches the independent Night 4; the campaign ends at Night 3.
// The Intruso is created above, as in every night from Night 2 on.
if (global.Noche == 4) {
    instance_create_depth(0, 0, -5000, obj_CajaMusical);
    // Keep the pause button and overlay above the rear view.
    with (obj_pauseManager) depth = -6000;
}
