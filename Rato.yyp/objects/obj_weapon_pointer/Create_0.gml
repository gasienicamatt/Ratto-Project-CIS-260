offset_y = 0;
host = obj_rato; // switch to self if doesn't work
next_rope = instance_create_depth(x,y+offset_y,0,obj_rope); 

attach = physics_joint_distance_create(host,next_rope,host.x,host.y,next_rope.x,next_rope.y,false);

with (next_rope)
{
	parent = other.id;

}

repeat(10)
{
	offset_y +=1;
	last_rope = next_rope;
	next_rope = instance_create_depth(x,y+offset_y,0,obj_rope);
	link = physics_joint_distance_create(last_rope,next_rope,last_rope.x,last_rope.y,next_rope.x,next_rope.y,false);

	with (next_rope)
	{
		parent = other.last_rope;

	}
}