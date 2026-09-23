// Define your distance and rotation angle
dist = global.swordLength+100;

//angle from the player to the anchor
rot = point_direction(obj_weapon_holder.x,obj_weapon_holder.y,obj_weapon_pointer.x,obj_weapon_pointer.y);

// Calculate the new X and Y coordinates around the object
px = obj_weapon_holder.x + lengthdir_x(dist, rot);
py = obj_weapon_holder.y + lengthdir_y(dist, rot);

// Draw a circle or point at that position
draw_set_color(c_red);
draw_circle(px, py, 4, false);