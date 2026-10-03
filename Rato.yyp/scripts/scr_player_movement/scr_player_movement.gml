function scr_player_movement()
{
	var spd = 2;
	var key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
	var key_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
	var key_down =  keyboard_check(vk_down) || keyboard_check(ord("S"));
	var key_up =  keyboard_check(vk_up)|| keyboard_check(ord("W"));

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