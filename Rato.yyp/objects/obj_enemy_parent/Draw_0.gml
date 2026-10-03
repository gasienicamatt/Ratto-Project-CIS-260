
if xprevious < x
{
	draw_sprite_ext(sprite_index,0,x,y,1,1,0,c_white,1);
}
else
{
	draw_sprite_ext(sprite_index,0,x,y,-1,1,0,c_white,1);
}

if showBarTimer > 0
{
	var barHeight = 10;
	var barWidth = 100;
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	draw_set_alpha(1);
	draw_healthbar(x-(sprite_width),y-(sprite_height+5),x+(sprite_width),y-(sprite_height+barHeight),barHp,c_olive,c_red,c_white,0,true,false)
}