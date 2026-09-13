if(parent !=1)
{
	if (parent == obj_rato)
	{
		draw_line_width(x,y,parent.x,parent.y-16,2);
	}
	else
	{
		draw_line_width(x,y,parent.x,parent.y,2);	
	}
}	

physics_draw_debug();


var dist = offset; // Distance from the object
var rot = point_direction(obj_rato.x,obj_rato.y-16,obj_weapon_pointer.x,obj_weapon_pointer.y);

// Calculate the new X and Y coordinates around the object
var px = lengthdir_x(1, rot);
var py = lengthdir_y(1, rot);

// Draw a circle or point at that position
draw_set_color(c_fuchsia);

physics_apply_force(phy_com_x, phy_com_y, px, py);