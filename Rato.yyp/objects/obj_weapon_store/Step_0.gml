if hurt_timer > 0
{
	hurt_timer--;	
}
/*
//detect collissions with enemies if the ball moves above it's harmeless speed
if (collision_circle(x,y,4,obj_enemy_parent,false,true) && hurt_timer <=0 && phy_speed > 5 && obj_int_player.sheath == false)
{
	var enemy = collision_circle(x,y,4,obj_enemy_parent,false,true);
	if enemy.phy_active == true
	{
		enemy.hit = true;
		enemy.dmgStack += floor(phy_speed);
		enemy.dmgTimer = 4;
		enemy.showBarTimer = 120;
		instance_create_depth(x,y,0,obj_weapon_hit);
	
		//set a timer so the ball doesn't keep colliding indefinitely
		hurt_timer = 10;	
		//show_debug_message("Star Spawned  x:"+string(x)+"  y:"+string(y)+"  spd" +string(floor(phy_speed)));
	}
}*/

//Fallback in case of physics bug

if point_distance(phy_position_x,phy_position_y,obj_weapon_holder_store.x,obj_weapon_holder_store.y) > count * (global.swordJointOffset*2) + 520
{
	phy_position_x = obj_weapon_holder_store.phy_position_x;
	phy_position_y = obj_weapon_holder_store.phy_position_y;
	phy_speed_x = 0;
	phy_speed_y = 0;
	phy_angular_velocity = 0;
}
if !(obj_int_player.sheath == true)
{
	if count == 0
	{
		phy_position_x = obj_weapon_holder_store.phy_position_x;
		phy_position_y = obj_weapon_holder_store.phy_position_y;	
		phy_speed_x = 0;
		phy_speed_y = 0;
	}
}