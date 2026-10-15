function scr_player_movement()
{
	var spd = 2;
	
	scr_controls();

	if (key_right || key_left || key_up || key_down)
	{
		phy_position_x += (key_right - key_left) * spd;
		phy_position_y += (key_down - key_up) * spd;
	}
	else
	{
		image_index = 0;
		image_speed = 0;
	}
	
	if instance_exists(obj_player)
	{
		obj_player.phy_position_x = phy_position_x;
		obj_player.phy_position_y = phy_position_y;
	}

}