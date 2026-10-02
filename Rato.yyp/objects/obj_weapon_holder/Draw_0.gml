depth = -999999;


rot = point_direction(x,y,obj_weapon_pointer.x,obj_weapon_pointer.y)+2;

// Calculate the new X and Y coordinates around the object
px = obj_weapon_holder.x + lengthdir_x(5, rot);
py = obj_weapon_holder.y + lengthdir_y(5, rot);
//draw_sprite(sprite_index,0,px,py)

phy_position_x = obj_player.x;
phy_position_y = obj_player.y-10;