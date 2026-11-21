// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_int_playercreate()
{
	//Sprite stuff
	base_image_speed = 0.2;
	
	//combat vars
	sheath = true;
	
	//lock in place
	phy_fixed_rotation = true;
	
	//debug
	showPhysDebug = -1;
	
	//Create weapon holder
	instance_create_depth(0,0,0,obj_weapon_pointer);

	//update physics world (60/30 looks decent)
	physics_world_update_speed(60);
	physics_world_update_iterations(30);

	//create sword parts
	scr_sword_rubbery();


}