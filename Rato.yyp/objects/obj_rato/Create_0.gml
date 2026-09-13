image_speed = 0.1;

phy_fixed_rotation = true;

//add a reliable anchor point for the layer
//fix the code, divide into chunks
// fix the player bounding box having to be disabled

damp_rat = 1;
freq_rat = 15;
flop_depth = 0;


dir_pointer = instance_create_depth(x,y+36,flop_depth,obj_weapon_dir);
offset_y = 4;
host = self; // switch to self if doesn't work
next_rope = instance_create_depth(x,y-16+offset_y,flop_depth,obj_rope); 



attach = physics_joint_distance_create(host,next_rope,host.x,host.y-16,next_rope.x,next_rope.y,false);
physics_joint_set_value(attach,phy_joint_damping_ratio,damp_rat);
physics_joint_set_value(attach,phy_joint_frequency,freq_rat);

with (next_rope)
{
	offset = other.offset_y;
	parent = other.id;
}

repeat(25)
{
	offset_y +=4;
	last_rope = next_rope;
	next_rope = instance_create_depth(x,y-16+offset_y,flop_depth,obj_rope);
	
	link = physics_joint_distance_create(last_rope,next_rope,last_rope.x,last_rope.y,next_rope.x,next_rope.y,false);
	physics_joint_set_value(attach,phy_joint_damping_ratio,damp_rat);
	physics_joint_set_value(attach,phy_joint_frequency,freq_rat);
	
	with (next_rope)
	{
		offset = other.offset_y;
		parent = other.last_rope;
		
	}
}
