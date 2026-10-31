function scr_enemy_state_movetoplayer()
{
	if object_get_name(object_index) == object_get_name(obj_enemy_mole)
	{
		if sprite_index != spr_empty_mask
		{
			spd = 2;
			xTarget = obj_player.x;
			yTarget = obj_player.y;
			sprite_index = spr_empty_mask;
			show_debug_message("Set speed and such for the mole")
		}
	}
	
	if (point_distance(myOval.phy_position_x, myOval.phy_position_y, xTarget, yTarget) > spd) 
	{
		// Get the angle to the target point
	    var _dir = point_direction(myOval.phy_position_x, myOval.phy_position_y, xTarget, yTarget);
    
	    // Break the movement speed down into X and Y components
	    myOval.phy_position_x += lengthdir_x(spd, _dir);
		myOval.phy_position_y += lengthdir_y(spd, _dir);
	} 
	else 
	{
	    // Snap to poisiton
	    myOval.phy_position_x = xTarget;
	    myOval.phy_position_y = yTarget;
		collide = true;
		state = scr_enemy_state_mole_preattack;
	}
}