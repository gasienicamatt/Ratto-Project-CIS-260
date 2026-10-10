function scr_enemy_state_panic()
{
	image_speed = 0.4;
	if timer1 <= 0
	{
		timer1 = floor(random_range(5,40));

		spd = (1 - ((hp / maxHp)))*3;
		xTarget = random_range(myOval.phy_position_x-300,myOval.phy_position_x+300);
		yTarget = random_range(myOval.phy_position_y-300,myOval.phy_position_y+300);
		show_debug_message("Target set to x:"+string(xTarget)+"  y:"+string(yTarget));
	}
	else
	{	
		if (sprite_index != spr_enemy_sheep_panic) sprite_index = spr_enemy_sheep_panic;
		show_debug_message("Moving towards the target");
		if (scr_phys_move_towards_point(myOval,spd,xTarget,yTarget) == false)
		{
			timer1 = -1;	
		}
		timer1--;
	}
	
	
}