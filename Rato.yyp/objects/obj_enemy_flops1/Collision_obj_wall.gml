/// @description Insert description here
// You can write your code in this editor

randx = camera_get_view_x(view_camera[0])+random(320)
randy = camera_get_view_y(view_camera[0])+random(180)
dir = point_direction(x,y,obj_rato.x,obj_rato.y)
phy_position_x+=lengthdir_x(spd*slowdown,dir)
phy_position_y+=lengthdir_y(spd*slowdown,dir)