function scr_sword_rubbery_store()
{
	//Variables
	damp_rat = 1;
	count = 1;
	freq_rat = 4;
	offset_y = global.swordJointOffset*2;
	loops = global.setSwordLoops
	base_offset = offset_y;
	global.swordLength = 0;

	//Holder and rope
	_holder = instance_create_depth(x,y-20,-9,obj_weapon_holder_store);
	_pointer = instance_create_depth(x,y+36,0,obj_weapon_dir_store);

	// Use the specific instance ID (_holder), not the object name
rope_spawn_x = _holder.x;
rope_spawn_y = _holder.y; // Removed + base_offset

// Rope 1
_next_rope = instance_create_depth(rope_spawn_x, rope_spawn_y, 0, obj_weapon_store); 

attach = physics_joint_weld_create(_holder, _next_rope, _holder.x, _holder.y, 0, freq_rat, damp_rat, false);


	with (_next_rope)
	{
		offset = other.base_offset;
		parent = other._holder;
		aiming = false;
		count = other.count;
	}
	count++;

	repeat(loops)
	{
		global.swordLength += offset_y;
	
		base_offset += offset_y;
	
		_last_rope = _next_rope;
	
		rope_spawn_y = _last_rope.y + offset_y
	
		_next_rope = instance_create_depth(_last_rope.x,rope_spawn_y,0,obj_weapon_store);
	
		link = physics_joint_weld_create(_last_rope,_next_rope,_last_rope.x,_last_rope.y, 0,freq_rat,damp_rat,false);
	
		with (_next_rope)
		{
			offset = other.base_offset;
			parent = other._last_rope;
			aiming = false;
			count = other.count;
		}
		count++;
	}
	with (_next_rope)
	{
		aiming = true;
	}
	global.swordLength += offset_y;
	
	global.swordLength += 5;

}