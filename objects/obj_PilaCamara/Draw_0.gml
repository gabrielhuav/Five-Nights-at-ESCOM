// Dibuja la pila con brillo al estar visible en su cámara.
if (image_alpha <= 0) exit;
gpu_set_texfilter(true);

gpu_set_blendmode(bm_add);
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale * 1.15, image_yscale * 1.15, 0, c_white, brillo);
gpu_set_blendmode(bm_normal);

// La pila encima del brillo
draw_self();

gpu_set_texfilter(false);
