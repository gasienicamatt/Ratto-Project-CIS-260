function scr_player_create()
{
	//Sprite stuff
	base_image_speed = 0.2;
	
	//Set vars
	hp = global.hp;
	maxHp = global.hp;
	
	//combat vars
	sheath = true;
	
	//lock in place
	phy_fixed_rotation = true;
	
	//debug
	showPhysDebug = -1;
	
	//Create weapon holder
	instance_create_depth(0,0,0,obj_weapon_pointer);

	//update physics world (60/30 looks decent)
	physics_world_update_speed(60);
	physics_world_update_iterations(30);

	//create sword parts
	scr_sword_rubbery();
	
	//Create collission
	instance_create_depth(x,y,0,obj_player_movementoval);
	

	/// @desc Function to handle adding XP and leveling up
	function add_xp(amount) 
	{
	    global.xp += amount;
		amt = amount;
		
		var barHp = clamp((global.xp / global.xp_required) * 100, 0, 100);
		
		with instance_create_depth(50+barHp,30,-999,obj_player_exp_numbers)
		{
			
			killTimer = 50;
			xp = other.amt;	
		}
    
	    // Check for level up (using a 'while' loop to handle massive chunk drops)
	    while (global.xp >= global.xp_required) 
		{
	        global.xp -= global.xp_required;             // Keep leftovers
	        global.lvl += 1;
        
	        // Increase the difficulty curve by 40% for the next level
	        global.xp_required = round(global.xp_required * global.xp_multiplier); 
        
	        // Restore hea;th
	        hp = maxHp;
			
			with instance_create_depth(phy_position_x,phy_position_y-35,-999,obj_player_exp_lvlup)
			{
				killTimer = 120;
			}	
			
			with(obj_enemy_movementoval)
			{
				var source_x = obj_player.x; 
				var source_y = obj_player.y;
				var force_strength = 555;
				var push_dir = point_direction(source_x, source_y, x, y);
    
			    var impulse_x = lengthdir_x(force_strength, push_dir);
			    var impulse_y = lengthdir_y(force_strength, push_dir);
				physics_apply_impulse(obj_player.x, obj_player.y, impulse_x, impulse_y)	
			}
	        show_debug_message("Leveled Up! Current Level: " + string(global.lvl));
			
	    }
	}
}