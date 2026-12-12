/// @description Erase the saved progress and keep the volume settings
ini_open("progreso.ini");
ini_section_delete("progreso");
ini_close();

// Refresh Continue right away: dimmed and disabled, labelled as a new game
with (obj_Continuar)
{
	habilitado = false;
	noche_actual = 1;
	image_alpha = 0.4;
}

with (obj_Extras)
{
	unlocked = false;
}
