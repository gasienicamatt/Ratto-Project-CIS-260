/// @description Insert description here

//Align to the 4x4 grid
var posXGrid = floor(phy_position_x) - (floor(phy_position_x) % 4);
var posYGrid = floor(phy_position_y) - (floor(phy_position_y) % 4);

draw_sprite_ext(sprite_index,-1,posXGrid,posYGrid,2,2,0,c_white,1);