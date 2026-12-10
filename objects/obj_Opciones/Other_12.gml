/// @description Apply the volume settings to the game sounds
// The gain is set on each sound asset, not on the sound that is playing: every
// later audio_play_sound of that asset uses it, so none of the game's calls
// to audio_play_sound has to change.

// Music: the tracks that play in a loop in the background
// (main menu, office, thanks screen).
var music = [snd_MM, snd_BKMusic, snd_TY, snd_CajaMusica, snd_CajaMelodia];

// Sound effects: every other sound the game plays.
var effects = [snd_6AM, snd_CamChng, snd_CamDown, snd_CamUp, snd_Electricidad,
    snd_EmptyButton, snd_Footsteps, snd_GameOver, snd_IntrusoJS, snd_Laser,
    snd_Night, snd_Reload, snd_DarCuerda, snd_GeneralTeclaJS,
    // Noche 3: teléfono, llamadas, la Operadora y el aturdimiento
    snd_Telefono_timbre, snd_Telefono_clic, snd_Llamada_N1, snd_Llamada_N3_guardia,
    snd_Llamada_N3_operadora, snd_Op_sinfaltas_1, snd_Op_sinfaltas_2, snd_Op_sinfaltas_3,
    snd_Op_sinfaltas_4, snd_Op_falta1_1, snd_Op_falta1_2, snd_Op_falta1_3, snd_Op_falta2_1,
    snd_Op_falta2_2, snd_Op_falta2_3, snd_Op_falta2_4, snd_Op_final_1, snd_Op_final_2,
    snd_Op_final_3, snd_Operadora_pasos, snd_Operadora_grito, snd_Respiracion, snd_Aturdido,
    // Noche 4: alerta de la caja trasera y grito del General Tecla
    snd_CajaAlerta, snd_GeneralTeclaGrito];

for (var i = 0; i < array_length(music); i++) {
    audio_sound_gain(music[i], global.vol_music, 0);
}
for (var i = 0; i < array_length(effects); i++) {
    audio_sound_gain(effects[i], global.vol_sfx, 0);
}
