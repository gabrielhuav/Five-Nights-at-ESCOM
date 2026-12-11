var _layout = layout();
if (_layout[0] <= 0) exit;
var _mx = (device_mouse_x_to_gui(0) - _layout[1]) / _layout[0];
var _my = (device_mouse_y_to_gui(0) - _layout[2]) / _layout[0];
var _pressed = device_mouse_check_button_pressed(0, mb_left);
var _held = device_mouse_check_button(0, mb_left);

if (show_card) {
    if (!card_frozen) {
        instance_deactivate_all(true);
        card_frozen = true;
        exit;
    }
    if (_pressed && point_in_rectangle(_mx, _my, card_button[0], card_button[1], card_button[2], card_button[3])) {
        show_card = false;
        block_front_input = true;
        instance_activate_all();
    }
    exit;
}

if (global.EnergyBlackout) {
    stop_box_audio();
    exit;
}

if (_pressed && (rear_view || (global.CameraUp == 0 && global.CambioCamara == 0))
    && point_in_rectangle(_mx, _my, turn_button[0], turn_button[1], turn_button[2], turn_button[3])) {
    rear_view = !rear_view;
    block_front_input = true;
    winding = false;
} else if (!_held && !device_mouse_check_button_released(0, mb_left)) {
    block_front_input = false;
}

// In the test build, F8 plays the same apparition used by the random timer.
var _test_hallucination = ALUCINACION_PRUEBA && (os_type == os_windows) && keyboard_check_pressed(vk_f8);

if (rear_view || global.CambioCamara != 0) {
    hallucination_remaining = 0;
} else if (_test_hallucination) {
    start_hallucination();
} else if (hallucination_remaining > 0) {
    if (hallucination_camera != (global.CameraUp == 1)) {
        hallucination_remaining = 0;
    } else {
        hallucination_remaining = max(0, hallucination_remaining - seconds_per_step);
    }
} else {
    hallucination_wait -= seconds_per_step;
    if (hallucination_wait <= 0) {
        start_hallucination();
        hallucination_wait = random_range(22, 40);
    }
}

var _over_wind = rear_view && point_in_rectangle(_mx, _my, wind_button[0], wind_button[1], wind_button[2], wind_button[3]);
winding = _over_wind && (_pressed || (winding && _held));

// Lose about 67 seconds of full charge at 10 PM, and 27 seconds late in the night.
var _drain = 1.5 + clamp(global.Hora, 0, 8) * 0.275;
charge = clamp(charge + ((winding ? 24 : 0) - _drain) * seconds_per_step, 0, 100);
if (charge <= 0) {
    stop_box_audio();
    global.JSBy = 5;
    room_goto(GameOver);
    exit;
}

if (rear_view) {
    if (melody_id == noone) melody_id = audio_play_sound(snd_CajaMelodia, 1, true);
} else if (melody_id != noone) {
    audio_stop_sound(melody_id);
    melody_id = noone;
}

if (charge <= 25) {
    alert_cooldown -= seconds_per_step;
    if (alert_cooldown <= 0) {
        alert_id = audio_play_sound(snd_CajaAlerta, 5, false);
        alert_cooldown = lerp(0.85, 3, charge / 25);
    }
} else {
    if (alert_id != noone) audio_stop_sound(alert_id);
    alert_id = noone;
    alert_cooldown = 0;
}
