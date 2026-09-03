/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
/// @description Insert description here
// You can write your code in this editor

//update depth and draw self
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
depth =-y
draw_sprite_ext(sprite_index,-1,x,y,1,1,0,c_white,1)

depth = 98

if instance_exists(obj_rato) && playCutscene = true
{
	if point_in_rectangle(obj_rato.x,obj_rato.y,bbox_left,bbox_top,bbox_right,bbox_bottom)
	{
		show_debug_message("cutscene")
		playCutscene = false	
		instance_create_depth(x,y,-9999,vid_kingdeath)
	}
}
draw_rectangle(bbox_left,bbox_top,bbox_right,bbox_bottom,true)