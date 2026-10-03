if hurt_timer > 0
{
	hurt_timer--;	
}

//detect collissions with enemies if the ball moves above it's harmeless speed
if (collision_circle(x,y,4,obj_enemy_parent,false,true) && hurt_timer <=0 && phy_speed > 5 && !mouse_check_button(mb_left))
{
	var enemy = collision_circle(x,y,4,obj_enemy_parent,false,true);
	
	enemy.hp -= floor(phy_speed);
	enemy.showBarTimer = 120;
	with instance_create_depth(x,y,-999,obj_weapon_damage_numbers)
	{
		dmg = floor(other.phy_speed);	
	}
	instance_create_depth(x,y,0,obj_weapon_hit);
	
	//set a timer so the ball doesn't keep colliding indefinitely
	hurt_timer = 10;	
	//show_debug_message("Star Spawned  x:"+string(x)+"  y:"+string(y)+"  spd" +string(floor(phy_speed)));
}

if keyboard_check(vk_space)
{
	image_xscale +=0.1;
	image_yscale +=0.1;
}