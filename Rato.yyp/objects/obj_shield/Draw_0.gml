/// @description Insert description here
// You can write your code in this editor
depth=-45
draw_sprite_ext(sprite_index,-1,x,y,1,1,1,c_white,1)
with instance_create_depth(random_range(x-4,x+2),y-16,0,obj_dot)
{
	color = c_aqua
	//xacc = random_range(-0.2,0.2)
}
with instance_create_depth(303,415,-999,obj_text)
{
	color = c_white
	text = "Hold 'X' to use #your shield"	
}