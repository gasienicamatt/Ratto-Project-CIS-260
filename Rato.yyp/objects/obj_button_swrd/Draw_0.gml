/// @description Insert description here
// You can write your code in this editor

draw_self()
image_speed = 0
if obj_rato_shopping.x> x && obj_rato_shopping.x < x+sprite_width
{
	draw_set_halign(fa_center)
	if global.swordLengthLvl < global.swordLvl
	{
		draw_set_color(c_lime)	
		draw_text(x,y-12,"Cost: 1 SP")
	}
	else
	{
		draw_set_color(c_red)	
		draw_text(x,y-12,"Need more SP")
	}
	
	draw_self()
	draw_self()
	draw_self()
	draw_set_alpha(0.7)
	draw_set_color(c_aqua)
	draw_rectangle(x,y,x+sprite_width,y+sprite_height,true)
	draw_set_alpha(true)
	if keyboard_check_pressed(ord("A")) && global.swordLengthLvl < global.swordLvl
	{
		global.swordHeight += sword_height
		global.swordWidth += sword_width
		global.swordLengthLvl++
		
		audio_stop_sound(snd_upgrade)
		audio_play_sound(snd_upgrade,1,false)
		
		for(var i = 30; i>0;i--)
		{
			with instance_create_depth(x+sprite_width/2,y+sprite_height/2,0,obj_dot_dir)
			{
				color = c_aqua
				xacc = random_range(-1,1)
				yacc = random_range(-1,1)
			}
		}
	}
}