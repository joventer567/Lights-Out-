if activated == true {
	global.battery43 = true;
	audio_play_sound(snd_battery, 1, false);
	instance_destroy()
}