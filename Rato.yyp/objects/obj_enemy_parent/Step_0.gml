if scr_enemy_activeroom_bool()
{
	//update depth each frame
	depth =-y;
	
	//kill
	if hp <= 0
	{
		state = scr_enemy_state_die;
	}
	
	//timer for showing hp bar
	if showBarTimer > 0
	{
		showBarTimer--;	
	}

	//stack damage
	if dmgTimer > 0
	{
		dmgTimer --;
	}
	else
	{
		if dmgTimer !=-10
		{
			var divide = 50;
			//deal damage
			hp -= dmgStack;
			with instance_create_depth(x,y-sprite_height,-999,obj_weapon_damage_numbers)
			{
				if other.dmgStack >= 100
				{
					killTimer = 100;
					txtEffect = "[rainbow][scale, "+ string(1+(other.dmgStack /divide)) +"]"
				}
				else if other.dmgStack >= 75
				{
					killTimer = 50;
					txtEffect = "[c_fuchsia][scale, "+ string(1+(other.dmgStack /divide)) +"]"
				}
				else if other.dmgStack >= 50
				{
					killTimer = 40;
					txtEffect = "[c_lime][scale, "+ string(1+(other.dmgStack /divide)) +"]"
				}
				else if other.dmgStack >= 25
				{
					killTimer = 35;
					txtEffect = "[c_aqua][scale, "+ string(1+(other.dmgStack /divide)) +"]"
				}
				else
				{
					killTimer = 30;
					txtEffect = "[c_white][scale, "+ string(1+(other.dmgStack /divide)) +"]"
				}
				dmg = other.dmgStack;	
			}
			dmgStack = 0;
			dmgTimer = -10;	
		}
	}
	

	//Turn off collissions sometimes
	if (collide == false)
	{
		phy_active = false;
	}
	else
	{
		phy_active = true;
	}
	state();
}