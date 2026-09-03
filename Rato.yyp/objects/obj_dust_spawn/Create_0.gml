/// @description Insert description here
// You can write your code in this editor
limit = 20


for (var i = limit; i>=0 ;i--)
{
	instance_create_depth(random_range(camera_get_view_x(view_camera[0]),camera_get_view_x(view_camera[0])+160),random_range(camera_get_view_y(view_camera[0]),camera_get_view_y(view_camera[0])+160),0,obj_dot_dust)
}



