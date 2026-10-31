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
		image_speed = 1;
		if sprite_index != spr_enemy_mole_idle
		{
			image_index = 0;
			sprite_index = spr_enemy_mole_idle;
		}
	}
	else if  (moleTimer < moleTimerMax && moleTimer > 0)
	{
		image_speed = 0.6;
		if sprite_index != spr_enemy_mole_alert
		{
			image_index = 0;
			sprite_index = spr_enemy_mole_alert;
		}
	}
	//initiate attack if the timer is full or if the player attacks
	else
	{
		image_speed = 0.4;
		if sprite_index != spr_enemy_mole_attack
		{
			image_index = 0;
			sprite_index = spr_enemy_mole_attack;
		}
	}
	
	//initiate attack if the timer is full or if the player attacks
	if moleTimer <=0
	{
		//attack state	
		moleTimer = moleAttDel;	
		//collide = false;
		state = scr_enemy_state_mole_preattack;
	}
}