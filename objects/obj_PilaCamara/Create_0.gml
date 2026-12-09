// Pila de batería coleccionable: aparece hasta 3 veces en una cámara aleatoria
camara_pickup = 0;
pickup_active = false;
image_alpha = 0;

apariciones_max=3;
apariciones=0;
duracion_visible=10;
recarga=2880;

// Programa la siguiente pila tras una espera al azar
// Se usa al iniciar la noche, al expirar la pila y al recoger una
programarSiguiente = function(){
	if(apariciones<apariciones_max){
		alarm[0] = game_get_speed(gamespeed_fps) * irandom_range(45, 150);
	}
};

programarSiguiente();

escala_base = 0.65;
anim_t = 0;
brillo = 0;
image_xscale = escala_base;
image_yscale = escala_base;