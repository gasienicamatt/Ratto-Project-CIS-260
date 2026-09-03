/// @description Insert description here
// You can write your code in this editor

//create sparkles
for(var i = 30; i>0;i--)
{
	with instance_create_depth(camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+45,0,obj_dot_dir)
	{
		color = c_yellow
		xacc = random_range(-1,1)
		yacc = random_range(-1,1)
	}
}

instance_create_depth(-200,-200,0,obj_crown)
instance_destroy()