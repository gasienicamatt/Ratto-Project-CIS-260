
if instance_exists(obj_player)
{
	if alarm_get(0) == -1
	{
		var enemy = other.enemyId;
		if instance_exists(enemy)
		{
			enemyDmg = enemy.contactDmg;
			obj_player.hp -= enemy.contactDmg;
			//obj_player.hp-=other.contactDmg;	
	
			//Push the player away from the enemy
			var dir = point_direction(enemy.phy_position_x, enemy.phy_position_y,phy_position_x, phy_position_y);
	
			// Calculate the component forces
			var force = enemy.contactDmg *100;
			var force_x = lengthdir_x(force, dir);
			var force_y = lengthdir_y(force, dir);

			// Apply the force at the center of mass of this object
			physics_apply_impulse(phy_position_x, phy_position_y, force_x, force_y);
		
			with instance_create_depth(obj_player.phy_position_x,obj_player.phy_position_y-30,-999,obj_weapon_damage_numbers)
			{
				killTimer = 50;
				txtEffect = "[c_red][scale, "+ string(1+(other.enemyDmg /10)) +"]"
				dmg = other.enemyDmg;	
			}
		
			alarm[0] = 45;
		}
		else
		{
			show_debug_message("Crash averted");	
		}
	}
}