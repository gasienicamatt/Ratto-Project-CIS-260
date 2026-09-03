/// @description Insert description here
// You can write your code in this editor
global.camx = cam_x
global.camy = cam_y
global.camera_follow = cam_follow
if cam_follow == false
{
	camera_set_view_pos(view_camera[0], cam_x-80, cam_y-45);
}

if create_instance != 0
{
	instance_create_depth(inst_x,inst_y,0,create_instance)	
}

if level_end
{
	
}

instance_destroy()