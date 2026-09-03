/// @description Insert description here
// You can write your code in this editor

if alarm_get(0) == -1
{
	draw_set_color(c_fuchsia)
}
else
{
	draw_set_color(c_red)	
}
draw_circle(centerX,centerY,radius,false)

if angletimer < 12
{
	draw_set_color(c_black)
}
else
{
	draw_set_color(c_purple)
}
draw_line_width(centerX,centerY,centerX + lengthdir_x(radius,point),centerY + lengthdir_y(radius,point),7)

draw_set_color(c_white)
draw_line_width(centerX,centerY,centerX + lengthdir_x(radius,direct),centerY + lengthdir_y(radius,direct),1)
draw_set_color(c_fuchsia)
draw_circle(centerX,centerY,radius-15,false)
draw_set_color(c_purple)
draw_circle(centerX,centerY,radius-15,true)

if alarm_get(0) == -1
{
	//when cursor goes too far
	show_debug_message(string(angletimer))
	direct += cw*presses
	angletimer -= abs(cw*presses)
	wait--

	if keyboard_check_pressed(ord("A")) && wait <=0
	{
		if angletimer < 15
		{
			cw *= -1
			point = direct + random_range(90,30) * cw
			presses += 0.02
			beat--
			angle1 = point_direction(centerX,centerY,centerX + lengthdir_x(radius,point),centerY + lengthdir_y(radius,point))//player
			angle2 = point_direction(centerX,centerY,centerX + lengthdir_x(radius,direct),centerY + lengthdir_y(radius,direct))//circle
			angletimer = abs(angle_difference(angle1,angle2))+margin
			wait = 3
			if beat == 0
			{
				//mark location as 'opened' for future use
				ds_list_add(global.completed_levels,rm)
				room_goto(rm)
				instance_destroy()	
			}
		}
		else
		{
			alarm_set(0,60)
		}
	}
	else
	{
		if angletimer <= 0 && wait <=0
		{
			alarm_set(0,60)
		}	
	}
}
	
draw_set_color(c_white)
draw_text(centerX,centerY,string(beat))