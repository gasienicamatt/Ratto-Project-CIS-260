/// @description Insert description here
// You can write your code in this editor
if keyboard_check_pressed(ord("A"))
{
	room_goto(global.last_zone)
}

if global.map_num == 1
{
	draw_sprite_ext(spr_stick,1,103,78,global.swordHeight,1*global.swordWidth,0,c_aqua,0.8)	
}
else
{
	draw_sprite_ext(spr_knife_whandle,0,103,78,global.swordHeight,1*global.swordWidth,0,c_aqua,1)	
	draw_sprite_ext(spr_knife_whandle2,0,103,78,1,1*global.swordWidth,0,c_aqua,1)	
}