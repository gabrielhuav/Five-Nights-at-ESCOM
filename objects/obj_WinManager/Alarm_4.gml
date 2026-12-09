/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 0E888C12
/// @DnDArgument : "code" "/// @description Execute Code$(13_10)if (global.Noche == 1) {$(13_10)    // Noche 1 ganada: minijuego antes de volver al menú$(13_10)    room_goto(rm_MGN1);$(13_10)} else {$(13_10)    // Noche 2 ganada, o salida de los agradecimientos de Noche 3$(13_10)    room_goto(MenuPrincipal);$(13_10)}"
/// @description Execute Code
if (global.Noche == 1) {
    // Noche 1 ganada: minijuego antes de volver al menú
    room_goto(rm_MGN1);
} else {
    // Noche 2 ganada, o salida de los agradecimientos de Noche 3
    room_goto(MenuPrincipal);
}