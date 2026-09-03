/// @description Insert description here
// You can write your code in this editor
/// @description Insert description here
// You can write your code in this editor

//update depth and draw self
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
depth =1000

if hitting == true
{
	if !audio_is_playing(snd_plink)	
	{
		audio_sound_pitch(snd_plink,0.2)
		audio_play_sound(snd_plink,0,false)	
	}
}

if hp <= 0
{
	//die
	if alpha <=0
	{
		audio_sound_pitch(snd_death,0.2)
		audio_play_sound(snd_death,0,false)
		ds_list_add(global.completed_levels,id)
		instance_destroy()
	}
	else
	{
		if spawn_dust == true
		{
			for (var i = 200;i>0;i--)
			{
				instance_create_depth(random_range(left,right),random_range(top,bottom),0,obj_dot_wallbit)	
			}
			spawn_dust = false
		}
		alpha-=0.01	
	}
}

