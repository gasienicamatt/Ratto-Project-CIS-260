// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_int_playermovement()
{
	
	if key_right
	{
		phy_position_x+=spd;	
	}
	if key_left
	{
		phy_position_x-=spd;	
	}
}