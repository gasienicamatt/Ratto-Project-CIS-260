
draw_set_alpha(1);
text = "[scale,2][white][alpha<1>][wave][rainbow]"+string(dmg);
draw_text_scribble(x, y, text);
scr_draw_reset();

y--;

if point_distance(xstart,ystart,x,y) > 40
{
	instance_destroy();	
}