function scr_draw_shadow(width,thickness,color,opacity)
{
	width /= 2;
	thickness /=2;
	draw_set_color(color);
	draw_set_alpha(opacity);
	draw_ellipse(x-width,y,x+width,y+thickness,false)
	
	scr_reset_format();
}