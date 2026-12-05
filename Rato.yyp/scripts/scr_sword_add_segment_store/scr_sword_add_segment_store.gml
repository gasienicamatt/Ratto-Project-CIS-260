function scr_sword_add_segment_store()
{
	global.setSwordLoops++;
	base_offset += offset_y;

	var _old_tip = _next_rope;
	_old_tip.aiming = false;

	var _spawn_x = _old_tip.x + lengthdir_x(offset_y, _old_tip.image_angle - 90);
	var _spawn_y = _old_tip.y + lengthdir_y(offset_y, _old_tip.image_angle - 90);

	_next_rope = instance_create_depth(_spawn_x, _spawn_y, 0, obj_weapon_store);
	_next_rope.phy_rotation = _old_tip.phy_rotation;

	link = physics_joint_weld_create(_old_tip, _next_rope, _old_tip.x, _old_tip.y, 0, freq_rat, damp_rat, false);

	with (_next_rope)
	{
	    offset = other.base_offset;
	    parent = _old_tip;
	    aiming = true;
	    count = other.count;
	}

	count++;
}