/// @description Insert description here
// You can write your code in this editor

if lower > 0
{
	y += 0.6	
	xscale += 0.2
	lower--
}
else
{
	if xscale != 1
	{
		y -= 1
		for (var i = 5;i>0;i--)
		{
			with instance_create_depth(x+random_range(-2,2),y+random_range(-2,2),depth+2,obj_dot)
			{
				xacc = random_range(-0.4,0.4)
				yacc = random_range(0.1,0.4)
				color = c_yellow
			}
		}
		xscale = 1	
	}
}
if gold <= 0 
{
	instance_destroy()	
}

if gold < 100
{
	image_index = 0
}
else if gold >= 100 && gold < 1000
{
	image_index = 1
}
else if gold >= 1000 && gold < 10000
{
	image_index = 2
}
else if gold >= 10000 && gold < 100000
{
	image_index = 3
}
else
{
	image_index = 4
}

if instance_exists(obj_rato)
{
	if point_distance(x,y,obj_rato.x,obj_rato.y) < 15
	{
		dir = point_direction(x,y,obj_rato.x,obj_rato.y)
		x+=lengthdir_x(1,dir)
		y+=lengthdir_y(1,dir)
	}
}

draw_sprite_ext(spr_gold,image_index,x,y,1,1,0,c_white,1)
