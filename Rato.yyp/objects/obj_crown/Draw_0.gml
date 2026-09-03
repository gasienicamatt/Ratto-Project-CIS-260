/// @description Insert description here
// You can write your code in this editor
depth=-45
draw_sprite_ext(sprite_index,-1,x,y,0.5,0.5,0,c_white,1)
with instance_create_depth(x,y,0,obj_dot)
{
	color = c_yellow
	xacc = random_range(-0.7,0.7)
	yacc = random_range(-0.05,-0.2)
}