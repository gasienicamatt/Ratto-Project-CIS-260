/// @description Insert description here
// You can write your code in this editor
draw_set_alpha(alpha)
draw_set_color(make_color_rgb(17,0,0))
draw_rectangle(left,top,right,bottom,false)

if alpha < 1
{
	phy_active = false	
}