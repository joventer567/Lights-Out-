audio_stop_all()

audio_play_sound(lights_on,1, true);
audio_play_sound(lights_off,0, true);

global.targetX = -1
global.targetY = -1

global.battery_num = 0;
audio_sound_gain(lights_on,1,0)
audio_sound_gain(lights_off,0,0)