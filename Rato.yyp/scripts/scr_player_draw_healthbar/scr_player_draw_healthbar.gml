function scr_player_draw_healthbar()
{
	///Draws player's healthbar
	//Variables for healthbar position, width, and height
	var barX = 10;
	var barY = 40;
	var barWidth = 200;
	var barHeight = 5;
	
	//Get the actual hp percentage on this frame
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	
	//Set alpha and the font in case
	draw_set_alpha(1);
	draw_set_font(fnt_kiwi);
	
	//Actually draw the healthbar
	draw_healthbar(barX,barY,barX + barWidth,barY + barHeight,barHp,c_black,c_gray,c_white,0,true,true)
}