// The Game Over room runs this attack before showing its defeat screen.
scare_frames = round(1.4 * game_get_speed(gamespeed_fps));
scare_age = 0;
show_game_over = false;
audio_play_sound(snd_GeneralTeclaGrito, 6, false);
