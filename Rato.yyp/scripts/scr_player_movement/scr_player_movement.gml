function scr_player_movement()
{
	var spd = 2;
	var key_right = keyboard_check(vk_right);
	var key_left = keyboard_check(vk_left);
	var key_down =  keyboard_check(vk_down);
	var key_up =  keyboard_check(vk_up);

	if (key_right || key_left || key_up || key_down)
	{
		image_speed =base_image_speed;		
	}
	else
	{
		image_index = 0;
		image_speed = 0;
	}

	if keyboard_check_pressed(ord("R"))
	{
		if global.setSwordLoops > 20
		{
			global.setSwordLoops=5;
		}
		else
		{
			global.setSwordLoops+=1;
		}
		room_restart();	
	}

	if keyboard_check_pressed(vk_escape)
	{
		room_goto(rm_worldmap);	
	}
	

	phy_position_x += (key_right - key_left) * spd;
	phy_position_y += (key_down - key_up) * spd;
}