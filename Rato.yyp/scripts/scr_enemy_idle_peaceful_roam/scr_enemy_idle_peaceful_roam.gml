function scr_enemy_idle_peaceful_roam()
{
	image_speed = 0.15;
	if timer1 <= 0
	{
		xpos = 0;
		ypos = 0;
		timer1 = floor(random_range(10,600));
		chance = choose(0, 1, 2)
		var run = false;
		if chance < 1
		{
			while (run == false)
			{
				spd = random_range(0.1,0.5);
				xTarget = random_range(myOval.phy_position_x-300,myOval.phy_position_x+300);
				yTarget = random_range(myOval.phy_position_y-300,myOval.phy_position_y+300);
				if collision_point(xTarget,yTarget,obj_enemy_parent,false,false) || collision_point(xTarget,yTarget,obj_wall,false,false)
				{
					run = false;
				}
				else if(!point_in_rectangle(xTarget, yTarget, 30, 30, room_width-30, room_height-30))
				{
					run = false;
				}
				else
				{
					run =	true;	
				}
			}
			//show_debug_message("Target set to x:"+string(xTarget)+"  y:"+string(yTarget));
		}
		else
		{
			if (sprite_index != spr_enemy_sheep_eating) sprite_index = spr_enemy_sheep_eating;
			myOval.phy_speed_x = 0;
			myOval.phy_speed_y = 0;
		}
	}
	else
	{	
		if chance < 1
		{
			if (sprite_index != spr_enemy_sheep_walking) sprite_index = spr_enemy_sheep_walking;
			//show_debug_message("Moving towards the target");
			if (scr_phys_move_towards_point(myOval,spd,xTarget,yTarget) == false)
			{
				timer1 = -1;	
			}
		}
		timer1--;
	}
	
	if hit ==true && state != scr_enemy_state_panic()
	{
		timer1 = -1;	
		state = scr_enemy_state_panic;
	}
}