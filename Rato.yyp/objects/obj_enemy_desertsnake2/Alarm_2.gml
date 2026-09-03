/// @description Insert description here
// You can write your code in this editor
with instance_create_depth(x+6*-face,y-10,99,obj_enemy_bullet)
{
	col = c_black
	xspd = 0.6
	yspd = 0.6
	dir = other.dir
	effect = "snek"
}
with instance_create_depth(x+6*-face,y-10,99,obj_enemy_bullet)
{
	col = c_black
	xspd = 0.6
	yspd = 0.6
	dir = other.dir-15
	effect = "snek"
}
with instance_create_depth(x+6*-face,y-10,99,obj_enemy_bullet)
{
	col = c_black
	xspd = 0.6
	yspd = 0.6
	dir = other.dir+15
	effect = "snek"
}
alarm[2] = random_range(60,240)