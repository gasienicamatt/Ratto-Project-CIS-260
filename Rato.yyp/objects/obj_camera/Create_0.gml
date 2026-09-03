/// @description Insert description here
// You can write your code in this editor
xpos = 0;
ypos = 0;

if instance_exists(obj_rato)
{
	x = obj_rato.x
	y = obj_rato.y
	camera_set_view_pos(view_camera[0], obj_rato.x-80, obj_rato.y-45);
	camera_set_view_speed(view_camera[0],1,1)
}