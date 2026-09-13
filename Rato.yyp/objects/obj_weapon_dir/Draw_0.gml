// Define your distance and rotation angle
var dist = 64; // Distance from the object
var rot = point_direction(obj_rato.x,obj_rato.y,obj_weapon_pointer.x,obj_weapon_pointer.y);

// Calculate the new X and Y coordinates around the object
var px = obj_rato.x + lengthdir_x(dist, rot);
var py = obj_rato.y + lengthdir_y(dist, rot);

// Draw a circle or point at that position
draw_set_color(c_red);
draw_circle(px, py, 4, false);