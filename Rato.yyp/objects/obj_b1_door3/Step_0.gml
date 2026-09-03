/// @description Insert description here
// You can write your code in this editor

if password == "ijklmno"
{
	audio_play_sound(snd_correct,2,false)
	if ds_list_find_index(global.completed_levels,string(room)) ==-1
	{
		audio_sound_pitch(mus_boss1_loop,0.1)
	}
	for(var i = 0;i<instance_number(obj_boss1_button);i++)
	{
		var inst = instance_find(obj_boss1_button,i);
		if inst.target == obj_b1_door3
		{
			inst.image_index = 3
			inst.alarm[0] = 120
		}
	}
	instance_destroy()	
}
else
{
	if string_length(password) >= 7
	{
		password = string_delete(password,1,7)
		audio_play_sound(snd_wrong,2,false)
		for(var i = 0;i<instance_number(obj_boss1_button);i++)
		{
			var inst = instance_find(obj_boss1_button,i);
			if inst.target == obj_b1_door3
			{
				inst.image_index = 2
				inst.alarm[0] = 60
			}
		}
	}
}
show_debug_message(string(password))