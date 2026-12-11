// Menu bounds in the same 1280 x 720 coordinates as Privacy and Options.
night4_button = [64, 497, 275, 554];

// Solo disponible tras completar la campaña (Noche 3).
ini_open("progreso.ini");
var _ganada = ini_read_real("progreso", "noche_ganada", 0);
ini_close();
unlocked = (_ganada >= 3);
