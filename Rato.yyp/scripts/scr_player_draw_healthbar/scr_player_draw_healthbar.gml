function scr_player_draw_healthbar()
{
	///Draws player's healthbar
	//Variables for healthbar position, width, and height
	var barX = 10;
	var barY = 5;
	var barWidth = 200;
	var barHeight = 12;
	
	//Get the actual hp percentage on this frame
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	
	//Set alpha and the font in case
	draw_set_alpha(1);
	draw_set_font(fnt_kiwi);
	
	//Actually draw the healthbar
	draw_healthbar(barX,barY,barX + barWidth,barY + barHeight,barHp,c_black,c_red,c_white,0,true,false)
}