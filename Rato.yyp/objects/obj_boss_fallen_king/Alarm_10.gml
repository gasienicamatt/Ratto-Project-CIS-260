/// @description Insert description here
// You can write your code in this editor
//blood
with instance_create_depth(x+random_range(-3,3),y-random_range(2,4),0,obj_dot_blood)
{
	color = c_red
	yacc = random_range(0.25,0.1)
}
alarm[10] = 10