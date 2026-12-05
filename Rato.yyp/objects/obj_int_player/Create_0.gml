/// @description Insert description here
// You can write your code in this editor
spd = 3;
image_speed = 0.1;
sheath = false;
drawUse = false;

instance_create_depth(0,0,0,obj_weapon_pointer);

//update physics world (60/30 looks decent)
physics_world_update_speed(60);
physics_world_update_iterations(30);

//create sword parts
scr_sword_rubbery_store();