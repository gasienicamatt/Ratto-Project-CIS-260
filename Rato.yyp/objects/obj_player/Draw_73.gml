/// @description Insert description here
// You can write your code in this editor
var key_down = keyboard_check_pressed(ord("P"))
if (key_down)
{
	showPhysDebug *=-1;
}

draw_set_color(c_orange);
if (showPhysDebug == 1) physics_draw_debug();