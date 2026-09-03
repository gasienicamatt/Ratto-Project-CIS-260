/// @description Insert description here
// You can write your code in this editor
if spd !=0
{
	with instance_create_depth(x,y-10,99,obj_enemy_bullet)
	{
		col = c_white
		xspd = 1.2
		yspd = 1.2
		dir = point_direction(x,y,obj_rato.x,obj_rato.y-10)
	}
}
alarm[2] = 60