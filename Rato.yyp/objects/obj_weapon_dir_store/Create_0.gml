//base distance to aim for when stretching the sword(expand upon length upgrade)
dist = global.swordLength;

//How far to draw the anchor point, clamp so it doesn't go outside the max
len = clamp(point_distance(obj_weapon_holder_store.x,obj_weapon_holder_store.y,obj_weapon_pointer.x,obj_weapon_pointer.y),0,dist);

//angle from the player to the anchor
rot = point_direction(obj_weapon_holder_store.x,obj_weapon_holder_store.y,obj_weapon_pointer.x,obj_weapon_pointer.y);

// Calculate the new X and Y coordinates around the object
px = obj_weapon_holder_store.x + lengthdir_x(len, rot);
py = obj_weapon_holder_store.y + lengthdir_y(len, rot);