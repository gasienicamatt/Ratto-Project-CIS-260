/// @description Insert description here
// You can write your code in this editor
with instance_create_depth(x+6*-face,y-10,99,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.3
	yspd = 0.3
	dir = other.dir
	effect = "snek"
	size = 6
}
alarm[2] = 600