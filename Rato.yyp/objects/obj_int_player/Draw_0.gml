/// @description Insert description here

//Align to the 4x4 grid
var posXGrid = floor(phy_position_x) - (floor(phy_position_x) % 4);
var posYGrid = floor(phy_position_y) - (floor(phy_position_y) % 4);
var face = 1;
if mouse_x < x
{
	face = -1;
}
else
{
	face = 1;
}
draw_sprite_ext(sprite_index,-1,posXGrid,posYGrid,2*face,2,0,c_white,1);