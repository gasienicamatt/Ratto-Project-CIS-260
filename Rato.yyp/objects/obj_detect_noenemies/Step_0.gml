/// @description Insert description here
// You can write your code in this editor
var enemy_inside = false
if instance_exists(obj_enemy_parent)
{
	for (var i = 0;i<instance_number(obj_enemy_parent);i++)
	{
		var inst = instance_find(obj_enemy_parent,i);
		if point_in_rectangle(inst.x,inst.y,x,y,x+sprite_width*image_xscale,y+sprite_height*image_yscale)
		{
			enemy_inside = true	
		}
	}
}

if !instance_exists(obj_enemy_parent) || enemy_inside == false
{
	show_debug_message("unlocked")
	global.camera_follow = true
	instance_destroy()	
}