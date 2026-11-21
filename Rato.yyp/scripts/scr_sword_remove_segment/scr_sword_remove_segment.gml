// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_sword_remove_segment()
{
	
	if (instance_exists(_next_rope) && instance_exists(_next_rope.parent) && _next_rope.parent != _holder)
	{
	    var _new_tip = _next_rope.parent;
    
	    instance_destroy(_next_rope);

	    _next_rope = _new_tip;
	    _next_rope.aiming = true;

		global.setSwordLoops--;
	    global.swordLength -= offset_y;
	    base_offset -= offset_y;
	    count--;
	}
}