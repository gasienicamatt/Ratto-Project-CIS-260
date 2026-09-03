/// @description Insert description here
// You can write your code in this editor

if hp < maxHp/2
{
	if !audio_is_playing(mus_desert_2)
	{
		audio_stop_all()
		audio_play_sound(mus_desert_2,1,true)
	}

	sprite_index = spr_bucket2
	name = "[c_red]Bucket of Sand?"
	with instance_create_depth(x,y-5,other.depth+1,obj_enemy_bullet)
	{
		col = c_orange
		xspd = 1
		yspd = 1
		dir = other.dir
	}
	with instance_create_depth(x,y-5,other.depth+1,obj_enemy_bullet)
	{
		col = c_orange
		xspd = 1
		yspd = 1
		dir = other.dir+180
	}
	dir = random_range(0,360)
}
alarm[2] = 5