audio_play_sound(light_click, 1,false)
global.lights_out = true;
instance_destroy()


with (obj_door) {
	opened = true
	sprite_index = spr_yesdoor
	
}

with (obj_door_tohub) {
	opened = true
	sprite_index = spr_yesdoor
}

with (obj_battery) {
	activated = true
	sprite_index = spr_battery
}
audio_sound_gain(lights_off, 1, 0)
audio_sound_gain(lights_on, 0,0)