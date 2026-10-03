function scr_player_draw_healthbar()
{
	var barX = 10;
	var barY = 10;
	var barWidth = 200;
	var barHeight = 5;
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	draw_set_alpha(1);
	draw_healthbar(barX,barY,barX + barWidth,barY + barHeight,barHp,c_black,c_gray,c_white,0,true,true)
}