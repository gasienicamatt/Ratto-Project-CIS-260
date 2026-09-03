/// @description Insert description here
// You can write your code in this editor

spd = global.spdBase + (global.spdLvl*0.03)

depth = -y

if keyboard_check_pressed(ord("A"))
{
	sword = true
	alarm[10] = 20
}

if sword == true
{ 
	if global.map_num == 1
	{
		draw_sprite_ext(spr_stick,1,x,y-5,face*global.swordHeight,1*global.swordWidth,0,c_white,1)	
	}
	else
	{
		draw_sprite_ext(spr_knife,1,x,y-5,face*global.swordHeight,1*global.swordWidth,0,c_white,1)	
	}
}
else
{
	if global.map_num == 1
	{
		draw_sprite_ext(spr_stick,0,x,y-5,face*global.swordWidth,1*global.swordHeight,0,c_white,1)
	}
	else
	{
		draw_sprite_ext(spr_knife,0,x,y-5,face*global.swordWidth,1*global.swordHeight,0,c_white,1)
	}
}
draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)

dir=point_direction(x,y,mouse_x,mouse_y)

//movement
if keyboard_check(vk_right)
{
	face = 1
	image_speed=0.2
	x+=spd
}
else if keyboard_check(vk_left)
{
	face = -1
	image_speed=0.2
	x-=spd
}
else
{
	image_speed = 0
	image_index = 0
}

//leave area
/*if keyboard_check(vk_escape) || mouse_check_button(mb_middle)
{
	room_goto(global.last_zone)
}*/

draw_set_halign(fa_left)
draw_set_color(c_yellow)
draw_text(1,79,string(global.gold)+"G")

if room = rm_place_bunbuns
{
	draw_set_color(c_black)
	draw_text(50,2,"Sword Points: "+string((global.swordLvl-global.swordLengthLvl)))	
	draw_text(50,4,"Sword Points: "+string((global.swordLvl-global.swordLengthLvl)))	
	draw_text(49,3,"Sword Points: "+string((global.swordLvl-global.swordLengthLvl)))
	draw_text(51,3,"Sword Points: "+string((global.swordLvl-global.swordLengthLvl)))
	draw_set_color(c_white)
	draw_text(50,3,"Sword Points: "+string((global.swordLvl-global.swordLengthLvl)))	
}
//draw_healthbar(1,86,20,88,(hp/maxHp)*100,c_gray,c_red,c_white,0,true,false)