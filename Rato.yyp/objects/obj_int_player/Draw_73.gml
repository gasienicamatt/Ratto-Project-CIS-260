/// @description Insert description here
// You can write your code in this editor
if drawUp == true
{
	draw_text(x,y-100,"[E]")	
}
if drawUse == true
{
	draw_text(x,y-100,"[E]- Buy")	
}

draw_set_color(c_red);
draw_set_alpha(1);
//physics_world_draw_debug(phy_debug_render_shapes);