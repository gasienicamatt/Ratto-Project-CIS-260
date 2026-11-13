function scr_player_draw_cheese()
{
	///Draws player's healthbar
	//Variables for healthbar position, width, and height
	var barX = 10;
	var barY = 40;
	
	//Set alpha and the font in case
	draw_set_alpha(1);
	draw_set_font(fnt_kiwi);
	
	//Draw cheese counter
	text = "[fnt_kiwi_shadow][fa_left][c_yellow]"+string(global.cheese)+" [spr_ico_cheese]";

	myText = scribble(text);

	myText.draw(barX,barY);
}