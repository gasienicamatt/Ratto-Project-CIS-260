function scr_enemy_state_mole_preattack()
{

	
	
	moleTimer--;
	if moleTimer < 30
	{
		image_speed = 0.7;
		if sprite_index != spr_enemy_mole_gounder
		{
			image_index = 0;
			sprite_index = spr_enemy_mole_gounder;
		}
	}
	else
	{
		if sprite_index == spr_empty_mask
		{
			image_speed = 0.2;
			if sprite_index != spr_enemy_mole_attack
			{
				image_index = 0;
				sprite_index = spr_enemy_mole_attack;
			}
		}
		else
		{
			image_speed = 0.2;
			if sprite_index != spr_enemy_mole_attack
			{
				image_index = 0;
				sprite_index = spr_enemy_mole_attack;
			}
		}
	}
	
	if moleTimer < 0
	{
		collide = false;
		moleTimer = moleAttDel;
		state = scr_enemy_state_movetoplayer;
	}
}