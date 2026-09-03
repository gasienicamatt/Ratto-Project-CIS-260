/// @description Insert description here
// You can write your code in this editor

draw_set_alpha(1)
draw_set_color(c_black)
draw_sprite(sprite,0,0,0)
//draw_rectangle(0,0,300,300,false)

var freq = 400
//var amp = 1

for (var i = 0; i<90;i++)
{
	draw_sprite_part_ext(sprite,0,1*sin((i*20+current_time)/freq),i,180,2,0,i,1,1,c_white,1)
	draw_sprite_part_ext(sprite,0,1.5*sin((i*20+current_time)/freq),i,180,1,0,i,1,1,c_white,0.3)
	draw_sprite_part_ext(sprite,0,2*sin((i*20+current_time)/freq),i,180,1,0,i,1,1,c_white,0.15)
}