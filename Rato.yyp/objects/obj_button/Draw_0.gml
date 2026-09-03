/// @description Insert description here
// You can write your code in this editor

base = 500 // base cost
inc = 1.1 // increment


if att != 0
{
	cost = base * global.attLvl
	//cost = base * power(inc,global.attLvl)
}
else if spd != 0
{
	cost = base * global.spdLvl
	//cost = base * power(inc,global.spdLvl)
}
else if hp!=0
{
	cost = base * global.hpLvl
	//cost = base * power(inc,global.hpLvl)
}
else if swrd!=0
{
	cost = base * global.swordLvl
	//cost = base * power(inc,global.swordLvl)
}
else if def!=0
{
	cost = base * global.defLvl
	//cost = base * power(inc,global.defLvl)
}
else
{
	cost = 999999999
}

cost = floor(cost/10) *10

draw_self()
image_speed = 0
draw_set_halign(fa_center)
draw_set_alpha(0.7)
draw_set_color(c_aqua)
if swrd > 0
{
	draw_text(x,y-17,"+Sword Point")
}
if obj_rato_shopping.x> x && obj_rato_shopping.x < x+sprite_width
{
	draw_rectangle(x,y,x+sprite_width,y+sprite_height,true)
}
draw_set_alpha(1)
if global.gold >= cost
{
	draw_set_color(c_lime)	
}
else
{
	draw_set_color(c_red)	
}
draw_set_alpha(0.5)
var maxlvl = 9999
if (global.attLvl + att <= maxlvl) && (global.spdLvl + spd <= maxlvl) && (global.hpLvl + hp <= maxlvl) && (global.swordLvl + swrd <= maxlvl) && (global.defLvl + def <= maxlvl)
{
	draw_text(x,y-12,string(cost)+"G")
}
else
{
	draw_text(x,y-12,"MAX")	
}
draw_set_alpha(1)
if obj_rato_shopping.x> x && obj_rato_shopping.x < x+sprite_width
{
	if (global.attLvl + att <= maxlvl) && (global.spdLvl + spd <= maxlvl) && (global.hpLvl + hp <= maxlvl) && (global.swordLvl + swrd <= maxlvl) && (global.defLvl + def <= maxlvl)
	{
		draw_text(x,y-12,string(cost)+"G")
	}
	else
	{
		draw_text(x,y-12,"MAX")	
	}
}
	
draw_self()
draw_self()
draw_self()
if obj_rato_shopping.x> x && obj_rato_shopping.x < x+sprite_width
{
	if keyboard_check_pressed(ord("A"))
	{
		if (global.attLvl + att <= 9999) && (global.spdLvl + spd <= 9999) && (global.hpLvl + hp <= 9999) && (global.swordLvl + swrd <= 9999) && (global.defLvl + def <= 9999)
		{
			if global.gold >= cost
			{
				global.gold -= cost
				global.attLvl += att
				global.spdLvl += spd
				global.hpLvl += hp
				global.swordLvl += swrd
				global.defLvl += def
		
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
			else
			{
				//if cant afford	
			}
		}
	}
}
