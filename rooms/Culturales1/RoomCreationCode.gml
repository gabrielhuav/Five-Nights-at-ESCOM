// Extras launches the independent Night 4 while the campaign ends at Night 2.
if (global.Noche == 4) {
    // Match the position and camera layer used by the Intruso in N2.
    if (!instance_exists(obj_Intruso)) {
        instance_create_layer(8, 936, "Cam01", obj_Intruso);
    }
    instance_create_depth(0, 0, -5000, obj_CajaMusical);
    // Keep the pause button and overlay above the rear view.
    with (obj_pauseManager) depth = -6000;
}
