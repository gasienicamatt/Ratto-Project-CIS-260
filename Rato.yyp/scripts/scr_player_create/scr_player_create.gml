function scr_player_create()
{
	//Sprite stuff
	base_image_speed = 0.2;
	
	//Set vars
	hp = global.hp;
	maxHp = global.hp;
	
	//lock in place
	phy_fixed_rotation = true;

	//update physics world (60/30 looks decent)
	physics_world_update_speed(60);
	physics_world_update_iterations(30);

	//create sword parts
	scr_sword_rubbery();
	
	//Create collission
	instance_create_depth(x,y,0,obj_player_movementoval);
}