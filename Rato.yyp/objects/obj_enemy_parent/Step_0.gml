depth =-y;
if hp <= 0
{
	instance_destroy();	
}
if showBarTimer > 0
{
	showBarTimer--;	
}

if dmgTimer > 0
{
	dmgTimer --;
}
else
{
	if dmgTimer !=-10
	{
		//deal damage
		hp -= dmgStack;
		with instance_create_depth(x,y-sprite_height,-999,obj_weapon_damage_numbers)
		{
			dmg = other.dmgStack;	
		}
		dmgStack = 0;
		dmgTimer = -10;	
	}
}