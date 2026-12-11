// Test build only: F8 shows a hallucination on demand (Windows). Keep it false in the normal build.
#macro ALUCINACION_PRUEBA false

// The rear view shares the existing night. Only the opening card freezes it.
show_card = true;
card_frozen = false;
rear_view = false;
block_front_input = false;
winding = false;
charge = 100;
seconds_per_step = 1 / game_get_speed(gamespeed_fps);
alert_cooldown = 0;
melody_id = noone;
alert_id = noone;

// Short visual hallucinations are independent of the box charge.
hallucination_wait = random_range(13, 24);
hallucination_remaining = 0;
hallucination_duration = 0.20;
hallucination_x = 0;
hallucination_camera = false;

start_hallucination = function() {
    hallucination_camera = (global.CameraUp == 1);
    hallucination_x = random_range(270, hallucination_camera ? 555 : 780);
    hallucination_remaining = hallucination_duration;
};

card_button = [445, 475, 835, 560];
turn_button = [940, 36, 1210, 118];
wind_button = [760, 416, 1130, 536];

layout = function() {
    var _w = display_get_gui_width();
    var _h = display_get_gui_height();
    var _scale = min(_w / 1280, _h / 720);
    return [_scale, (_w - 1280 * _scale) / 2, (_h - 720 * _scale) / 2];
};

stop_box_audio = function() {
    if (melody_id != noone) audio_stop_sound(melody_id);
    if (alert_id != noone) audio_stop_sound(alert_id);
    melody_id = noone;
    alert_id = noone;
    winding = false;
};
