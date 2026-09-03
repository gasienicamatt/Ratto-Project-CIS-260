/// @description Insert description here
// You can write your code in this editor
depth=-45
draw_sprite_ext(sprite_index,-1,x,y,1,1,1,c_white,1)
with instance_create_depth(random_range(x-4,x+2),y-16,0,obj_dot)
{
	color = c_yellow
	//xacc = random_range(-0.2,0.2)
}
if instance_exists(obj_rato) && pickable == true
{
	if point_distance(x,y,obj_rato.x,obj_rato.y) < 15
	{
		dir = point_direction(x,y,obj_rato.x,obj_rato.y)
		x+=lengthdir_x(1,dir)
		y+=lengthdir_y(1,dir)
	}
}
if pickable == false
{
	if point_distance(x,y,camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+45) > 0.5
	{
		dir = point_direction(x,y,camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+45)
		x+=lengthdir_x(0.3,dir)
		y+=lengthdir_y(0.3,dir)
	}
	else
	{
		x=camera_get_view_x(view_camera[0])+80
		y=camera_get_view_y(view_camera[0])+45
		pickable = true	
	}
}