
draw_self();

if showBarTimer > 0
{
	var barHp = clamp((hp / maxHp) * 100, 0, 100);
	draw_set_alpha(1);
	draw_healthbar(x-(sprite_width),y-(sprite_height+5),x+(sprite_width),y-(sprite_height+15),barHp,c_black,c_red,c_green,0,true,true)
}