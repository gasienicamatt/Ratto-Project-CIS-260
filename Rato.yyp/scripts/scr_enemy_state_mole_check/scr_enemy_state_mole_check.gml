function scr_enemy_state_mole_check()
{
	
	var aggroRange = 200;
	
	if (instance_exists(obj_player) && moleTimer > 0)
	{
		if point_distance(obj_player.phy_position_x,obj_player.phy_position_y,phy_position_x,phy_position_y) < aggroRange
		{
			moleTimer--;
			moleTimer = clamp(moleTimer,0,moleTimerMax);
		}
		else if moleTimer >0
		{
			moleTimer+=3;
			moleTimer = clamp(moleTimer,0,moleTimerMax);
		}
		if hit == true
		{
			moleTimer = 0;	
		}
	}
	
	
	//idle when the player is far away
	if (moleTimer >= moleTimerMax)
	{
		image_speed = 0.5;
		if sprite_index != spr_enemy_mole_idle
		{
			image_index = 0;
			sprite_index = spr_enemy_mole_idle;
		}
	}
	else if  (moleTimer < moleTimerMax && moleTimer > 0)
	{
		image_speed = 0.5;
		if sprite_index != spr_enemy_mole_alert
		{
			image_index = 0;
			sprite_index = spr_enemy_mole_alert;
		}
	}
	//initiate attack if the timer is full or if the player attacks
	else
	{
		image_speed = 0.5;
		if sprite_index != spr_enemy_mole_attack
		{
			image_index = 0;
			sprite_index = spr_enemy_mole_attack;
		}
	}
	
	
	
	//lower the timer if player is enarby
	
	
	
	//initiate attack if the timer is full or if the player attacks
	if moleTimer <=0
	{
		//attack state	
	}
	
	/*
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
	}*/
	
	
}