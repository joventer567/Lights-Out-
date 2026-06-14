if activated == true {
	global.battery42 = true;
	audio_play_sound(snd_battery, 1, false);
	instance_destroy()
}