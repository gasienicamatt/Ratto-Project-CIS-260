function scr_player_draw_expbar()
{
	///Draws player's healthbar
	//Variables for healthbar position, width, and height
	var barX = 50;
	var barY = 25;
	var barWidth = 50;
	var barHeight = 3;
	
	//Draw level
	text = "[fnt_kiwi_shadow][c_aqua]LV "+string(global.lvl);

	myText = scribble(text);

	myText.draw(barX-45,barY-5);
	
	//Get the actual hp percentage on this frame
	var barHp = clamp((global.xp / global.xp_required) * 100, 0, 100);
	
	//Actually draw the healthbar
	draw_healthbar(barX,barY,barX + barWidth + global.xp_required,barY + barHeight,barHp,c_teal,c_aqua,c_aqua,0,true,true)
}