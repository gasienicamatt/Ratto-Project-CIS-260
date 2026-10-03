
x = mouse_x;
y = mouse_y;

//Stub for the map
var inst = instance_position(mouse_x, mouse_y, obj_map_spot);

if (inst != noone)
{
	if mouse_check_button_pressed(mb_left)
	{
		room_goto(inst.targetRoom);	
	}
}