function scr_player_draw_expbar()
{
	///Draws player's healthbar
	//Variables for healthbar position, width, and height
	var barX = 10;
	var barY = 25;
	var barWidth = 100;
	var barHeight = 3;
	
	//Get the actual hp percentage on this frame
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	
	//Actually draw the healthbar
	draw_healthbar(barX,barY,barX + barWidth,barY + barHeight,barHp,c_dkgray,c_teal,c_aqua,0,true,false)
}