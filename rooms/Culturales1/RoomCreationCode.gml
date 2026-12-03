// Extras launches the independent Night 4 while the campaign ends at Night 2.
if (global.Noche == 4) {
    instance_create_depth(0, 0, -5000, obj_CajaMusical);
    // Keep the pause button and overlay above the rear view.
    with (obj_pauseManager) depth = -6000;
}
