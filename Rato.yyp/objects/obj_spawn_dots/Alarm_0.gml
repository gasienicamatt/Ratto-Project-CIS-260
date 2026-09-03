/// @description Insert description here
// You can write your code in this editor

with instance_create_depth(x,y,0,obj_dot)
{
	color = other.color
	xacc = other.xacc
	yacc = other.yacc
}

alarm[0]= random_range(timer_min,timer_max)