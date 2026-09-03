/// @description Insert description here
// You can write your code in this editor
if hp > maxHp/2
{
	with instance_create_depth(x-20,y-3,0,obj_enemy_bullet)
	{
		col = c_lime
		xspd = 0.8
		yspd = 0.8
		dir = 180
		size = 4
	}
}
else
{	
	if hp < maxHp/4
	{
		with instance_create_depth(x-20,y-3,0,obj_enemy_bullet)
		{
			col = c_lime
			xspd = 1
			yspd = 1
			dir = 140
			size = 6
			bounce = 3
			effect = "bounce"
		}
		with instance_create_depth(x-20,y-3,0,obj_enemy_bullet)
		{
			col = c_lime
			xspd = 1
			yspd = 1
			dir = 220
			size = 6
			bounce = 3
			effect = "bounce"
		}
	}
	else
	{
		with instance_create_depth(x-20,y-3,0,obj_enemy_bullet)
		{
			col = c_lime
			xspd = 1
			yspd = 1
			dir = 180
			size = 6
			bounce = 3
			effect = "bounce"
		}
	}
}

alarm[2] = 120
if hp < maxHp/4
{
	alarm[2] = 60
}