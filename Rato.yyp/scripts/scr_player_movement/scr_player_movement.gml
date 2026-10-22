function scr_player_movement()
{	
	scr_controls();

	if (key_right || key_left || key_up || key_down)
	{
		if (spd == 0) spd = 0.5;
		
		dirHor = (key_right - key_left);
		dirVer =  (key_down - key_up);
		spd += spdIncr;
	}
	else
	{
		image_index = 0;
		image_speed = 0;
		spd-= spdDecr;
	}
	
	if instance_exists(obj_player)
	{
		obj_player.phy_position_x = phy_position_x;
		obj_player.phy_position_y = phy_position_y;
	}
	
	spd = clamp(spd,0,maxSpd);
	
	if spd !=0
	{
		phy_position_x += dirHor * spd;
		phy_position_y += dirVer * spd;	
	}
	
	//show_debug_message("speed: " + string(spd));
}