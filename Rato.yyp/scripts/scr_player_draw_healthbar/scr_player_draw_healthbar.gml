function scr_player_draw_healthbar()
{
	///Draws player's healthbar
	//Variables for healthbar position, width, and height
	var barX = 30;
	var barY = 10;
	var barWidth = 80;
	var barHeight = 8;
	var padding = 4;
	
	//Get the actual hp percentage on this frame
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	
	//Set alpha and the font in case
	draw_set_alpha(1);
	draw_set_font(fnt_kiwi);
	
	//Actually draw the healthbar
	draw_sprite(spr_ui_heart,-1,barX-22,barY);
	draw_set_color(c_black);
	draw_set_alpha(1);
	draw_rectangle(barX-padding,barY-padding,barX + barWidth+padding,barY + barHeight+padding,false)
	draw_healthbar(barX,barY,barX + barWidth,barY + barHeight,barHp,c_red,c_lime,c_lime,0,true,false)
}