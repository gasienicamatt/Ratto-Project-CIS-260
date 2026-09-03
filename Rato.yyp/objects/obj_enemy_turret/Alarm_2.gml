/// @description Insert description here
// You can write your code in this editor
if bashed == false
{
	with instance_create_depth(x,y-12,99,obj_enemy_bullet)
	{
		col = c_white
		xspd = 1.2
		spd = 1.2
		dir = 0
		size = 2
	}

	with instance_create_depth(x,y-12,99,obj_enemy_bullet)
	{
		col = c_white
		xspd = 1.2
		yspd = 1.2
		dir = 180
		size = 2
	}
}
alarm[2] = 120

