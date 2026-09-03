//global.camera_follow = false
if ds_list_find_index(global.completed_levels,string(room)) ==-1
{
	audio_stop_all()
	audio_play_sound(mus_boss1_loop,1,true)
	audio_sound_pitch(mus_boss1_loop,0.8)
	audio_group_set_gain(audiogroup_default,0,0)
	audio_group_set_gain(audiogroup_default,1,10000)
}
else
{
	audio_stop_all()
	audio_play_sound(mus_boss1_loop,1,true)
	audio_sound_pitch(mus_boss1_loop,0.1)
}

global.cam_follow = true