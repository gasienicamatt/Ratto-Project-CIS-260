function scr_player_draw_healthbar()
{
	var barX = 10;
	var barY = 40;
	var barWidth = 200;
	var barHeight = 5;
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	draw_set_alpha(1);
	draw_set_font(fnt_kiwi);
	//scribble_anim_wave(3, 200, 0.02);
	draw_healthbar(barX,barY,barX + barWidth,barY + barHeight,barHp,c_black,c_gray,c_white,0,true,true)
	text = scribble("[wave][c_red][scale, 1.2] H e a l t h[/wave]");
	text.starting_format("fnt_kiwi", 0xFFFFFF);
	text.draw(barX, barY-25);
}