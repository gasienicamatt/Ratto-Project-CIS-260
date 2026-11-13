// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_player_draw_bars()
{
	draw_set_colour(c_black);
	draw_set_alpha(1);
	
	var thickness = 32;
	var width = 100;
	
	draw_rectangle(0,0,width,thickness,false);
	//draw_rectangle(0,360-thickness,640,360,false);
	
}