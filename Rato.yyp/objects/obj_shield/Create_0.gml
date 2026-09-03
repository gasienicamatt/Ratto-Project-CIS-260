/// @description Insert description here
// You can write your code in this editor
depth = -y
image_speed = 1
alarm[0] = 60

pickable = false
for(var i = 30; i>0;i--)
{
	with instance_create_depth(x,y,0,obj_dot_dir)
	{
		color = c_yellow
		xacc = random_range(-1,1)
		yacc = random_range(-1,1)
	}
}

audio_play_sound(snd_key,0,false)