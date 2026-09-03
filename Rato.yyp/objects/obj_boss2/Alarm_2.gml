/// @description Insert description here
// You can write your code in this editor
show_debug_message("bullet")
with instance_create_depth(x-25,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 1
	yspd = 1
	dir = -110
	bounce = 4
	effect = "bounce"
	size = 4
}
with instance_create_depth(x-20,y,99,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = -100
	bounce = 1
	effect = "bounce"
	size = 4
}
with instance_create_depth(x,y,99,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = -100
	bounce = 1
	effect = "bounce"
	size = 4
}
with instance_create_depth(x+20,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = -100
	bounce = 1
	effect = "bounce"
	size = 4
}
with instance_create_depth(x+40,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = -100
	bounce = 1
	effect = "bounce"
	size = 4
}
with instance_create_depth(x-25,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 1
	yspd = 1
	dir = 110
	bounce = 4
	effect = "bounce"
	size = 4
}
with instance_create_depth(x-20,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = 100
	bounce = 1
	effect = "bounce"
	size = 4
}
with instance_create_depth(x,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = 100
	bounce = 1
	effect = "bounce"
	size = 4
}
with instance_create_depth(x+20,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = 100
	bounce = 1
	effect = "bounce"
	size = 4
}
with instance_create_depth(x+40,y,0,obj_enemy_bullet)
{
	col = c_lime
	xspd = 0.8
	yspd = 0.8
	dir = 100
	bounce = 1
	effect = "bounce"
	size = 4
}
if hp < maxHp/4
	{
	with instance_create_depth(x+40,y,0,obj_enemy_bullet)
	{
		col = c_lime
		xspd = 1
		yspd = 1
		dir = random_range(0,360)
		bounce = 1
		effect = "bounce"
		size = 4
	}
	with instance_create_depth(x+40,y,0,obj_enemy_bullet)
	{
		col = c_lime
		xspd = 1
		yspd = 1
		dir = random_range(0,360)
		bounce = 1
		effect = "bounce"
		size = 4
	}
	with instance_create_depth(x+40,y,0,obj_enemy_bullet)
	{
		col = c_lime
		xspd = 1
		yspd = 1
		dir = random_range(0,360)
		bounce = 1
		effect = "bounce"
		size = 4
	}
}

alarm[3] = 120
if hp < maxHp/4
{
	alarm[3] = 60
}