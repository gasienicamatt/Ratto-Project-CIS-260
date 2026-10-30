
if scr_enemy_activeroom_bool()
{
	if myOval.phy_speed_x > 0
	{
		draw_sprite_ext(sprite_index,-1,x,y,1,1,0,c_white,1);
	}
	else
	{
		draw_sprite_ext(sprite_index,-1,x,y,-1,1,0,c_white,1);
	}

	if showBarTimer > 0 && hp>0
	{
	
		var barHeight = 10;
		var barWidth = 100;
		var stroke = 5;
		var barHp = clamp((hp / maxHp) * 100, 0, 100);
		draw_set_font(fnt_kiwi);
		draw_set_halign(fa_left);
		draw_text(x-(sprite_width),y-(sprite_height+25),string(hp));
		draw_set_alpha(1);
		draw_set_color(c_olive);
		//draw_rectangle(x-(sprite_width)-stroke,y-(sprite_height+5)-stroke,x+(sprite_width)+stroke,y-(sprite_height+barHeight)+stroke,false);
		draw_healthbar(x-(sprite_width),y-(sprite_height+5),x+(sprite_width),y-(sprite_height+barHeight),barHp,c_olive,c_red,c_white,0,true,false);
	}
}