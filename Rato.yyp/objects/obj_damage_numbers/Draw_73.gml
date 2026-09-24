
draw_set_alpha(1);
draw_set_color(c_white);
draw_text(x,y,string(dmg));
scr_reset_format();

y--;

if point_distance(xstart,ystart,x,y) > 40
{
	instance_destroy();	
}