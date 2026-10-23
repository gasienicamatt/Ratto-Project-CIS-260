function scr_player_movement()
{	
	scr_controls();
	
	if alarm_get(0) == -1
	{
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
	
		if (dirHor !=0 && dirVer !=0)
		{
			spd = clamp(spd,0,maxSpd*0.8);
		}
		else
		{
			spd = clamp(spd,0,maxSpd);
		}
	
		if spd !=0
		{
			phy_position_x += dirHor * spd;
			phy_position_y += dirVer * spd;	
		}
	}
	else
	{
		spd = 0;	
	}
	
	if instance_exists(obj_player)
	{
		obj_player.phy_position_x = phy_position_x;
		obj_player.phy_position_y = phy_position_y;
	}
	
	//show_debug_message("speed: " + string(spd));
}