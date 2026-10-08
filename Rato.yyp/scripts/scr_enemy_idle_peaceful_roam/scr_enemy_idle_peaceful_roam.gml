function scr_enemy_idle_peaceful_roam()
{
	
	if alarm_get(0) < 0
	{
		xpos = 0;
		ypos = 0;
		alarm[0] = floor(random_range(10,100));
		state = choose(0, 1, 2)
		if state < 1
		{
			spd = random_range(3,5);
			xTarget = random_range(myOval.phy_position_x-300,myOval.phy_position_x+300);
			yTarget = random_range(myOval.phy_position_y-300,myOval.phy_position_y+300);
			show_debug_message("Target set to x:"+string(xTarget)+"  y:"+string(yTarget));
		}
		else
		{
			myOval.phy_speed_x = 0;
			myOval.phy_speed_y = 0;
		}
	}
	else
	{	
		if state < 1
		{
			show_debug_message("Moving towards the target");
			if (scr_phys_move_towards_point(myOval,spd,xTarget,yTarget) == false)
			{
				alarm[0] = -1;	
			}
		}
	}
}