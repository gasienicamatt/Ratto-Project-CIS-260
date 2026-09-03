/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
dir = point_direction(x,y,obj_rato.x,obj_rato.y)
event_inherited();

var rn = random_range(-1,2)
rn=clamp(rn,0,2)

hp -= rn


with instance_create_depth(x+random_range(-5,5),y-random_range(2,6),0,obj_dot)
{
	color = c_aqua
	yacc = random_range(0.25,0.1)
}
