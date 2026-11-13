function scr_player_draw_expbar()
{
	///Draws player's healthbar
	//Variables for healthbar position, width, and height
	var barX = 30;
	var barY = 28;
	var barWidth = 50;
	var barHeight = 4;
	var padding = 2;
	
	//Draw level
	text = "[fnt_kiwi_shadow][fa_left][c_aqua]XP";

	myText = scribble(text);

	myText.draw(barX-20,barY-5);
	
	//Get the actual hp percentage on this frame
	var barHp = clamp((global.xp / global.xp_required) * 100, 0, 100);
	
	//Actually draw the healthbar
	draw_set_color(c_aqua);
	draw_rectangle(barX-padding,barY-padding,barX + barWidth+padding,barY + barHeight+padding,false);
	draw_healthbar(barX,barY,barX + barWidth,barY + barHeight,barHp,c_teal,c_aqua,c_aqua,0,true,false)
}