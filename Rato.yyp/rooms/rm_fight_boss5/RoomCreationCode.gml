//global.camera_follow = false
audio_stop_all()
audio_play_sound(mus_boss1_loop,1,true)
audio_group_set_gain(audiogroup_default,0,0)
audio_group_set_gain(audiogroup_default,1,10000)
global.cam_follow = true