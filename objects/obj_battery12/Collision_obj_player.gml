if activated == true {
	global.battery12 = true;
	instance_destroy()
	audio_play_sound(snd_battery, 1, false);
}