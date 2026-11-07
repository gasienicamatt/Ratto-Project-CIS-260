/// @description Insert description here
// You can write your code in this editor
draw_set_colour(c_blue)
if (instance_exists(enemyId)&& instance_exists(obj_player))
{
	if (obj_player.showPhysDebug == 1) physics_draw_debug();
}