/// @description Insert description here
// You can write your code in this editor

draw_set_alpha(clamp(life/maxLife,0,opacity))
draw_set_color(color)
draw_rectangle(x,ceiling,x,ceiling,false)
ceiling += yacc
x+=xacc + random_range(-0.01,0.01)
xacc *=0.999

life--
if life <=0 || ceiling > ystart
{
	instance_destroy()	
}
if !point_in_rectangle(x,y,camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+160,camera_get_view_y(view_camera[0])+90)
{
	instance_destroy()	
}

draw_set_alpha(1)