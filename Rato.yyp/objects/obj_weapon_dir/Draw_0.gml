// Define your distance and rotation angle
if obj_player.sheath == true
{
	if (dist >5) dist-=5;
}
else
{
	if (dist < global.swordLength)
	{
		dist+=5;	
		
	}
}



//angle from the player to the anchor
rot = point_direction(obj_weapon_holder.x,obj_weapon_holder.y,obj_weapon_pointer.x,obj_weapon_pointer.y);

// Calculate the new X and Y coordinates around the object
px = obj_weapon_holder.x + lengthdir_x(dist, rot);
py = obj_weapon_holder.y + lengthdir_y(dist, rot);

// Draw a circle or point at that position
draw_set_color(c_white);
draw_set_alpha(0.8);
//draw_circle(px, py, 4, true);