/// @description Insert description here
// You can write your code in this editor

if create_instance != 0
{
	with instance_create_depth(inst_x,inst_y,0,create_instance)	
	{
		image_xscale = other.inst_xscale	
		image_yscale = other.inst_yscale
	}
}

instance_destroy()