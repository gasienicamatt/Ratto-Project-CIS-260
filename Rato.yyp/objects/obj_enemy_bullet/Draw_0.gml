/// @description Insert description here
// You can write your code in this editor

depth = -(y+7)

var Amp = 10; //How "Stretched" the wave is
var Freq = 200  //How much to increase the waves amplitude by (in px)

snek = dir + Amp*sin(current_time/Freq);

draw_set_alpha(0.5)
draw_set_color(merge_color(col,c_dkgray,0.5))
draw_ellipse(x-size*2,y+8,x+size*2,y+12,false)
draw_set_color(col)
draw_set_alpha(1)
draw_circle(x,y,size,false)
//show_debug_message(snek)
if obj_rato.start == true
{
	if effect == "snek"
	{
		x+=lengthdir_x(xspd,snek)
		y+=lengthdir_y(yspd,snek)

		dir+=rot
	}
	else
	{
		x+=lengthdir_x(xspd,dir)
		y+=lengthdir_y(yspd,dir)

		dir+=rot
	}
	if !point_in_rectangle(x,y,camera_get_view_x(view_camera[0])-500,camera_get_view_y(view_camera[0])-500,camera_get_view_x(view_camera[0])+660,camera_get_view_y(view_camera[0])+660)
	{
		show_debug_message("outside bounds")
		instance_destroy()	
	}
	if effect != "bounce" 
	{
		if collision_point(x,y+10,obj_wall,false,true)
		{
			for(var i = 5; i>0;i--)
			{
				with instance_create_depth(x,y,0,obj_dot_dir_life)
				{
					var newDir = other.dir + random_range(-50,50)
					var newSpd = random_range(other.spd-0.4,other.spd)
					color = other.col
					xacc = lengthdir_x(newSpd,newDir-180)
					yacc = lengthdir_y(newSpd,newDir-180)
					life = 20
					maxLife = life
				}
			}
			instance_destroy()	
		}
	}
	else
	{
	
		if collision_point(x,y+10+3,obj_wall,false,true) || collision_point(x,y+10-3,obj_wall,false,true)
		{
			yspd *=-1
			if bounce > 0
			{
				bounce--
				//dir = dir -180
				x+=lengthdir_x(xspd,dir)
				y+=lengthdir_y(yspd,dir)
			}
			else
			{
				for(var i = 5; i>0;i--)
				{
					with instance_create_depth(x,y,0,obj_dot_dir_life)
					{
						var newDir = other.dir + random_range(-50,50)
						var newSpd = random_range(other.spd-0.4,other.spd)
						color = other.col
						xacc = lengthdir_x(newSpd,newDir-180)
						yacc = lengthdir_y(newSpd,newDir-180)
						life = 20
						maxLife = life
					}
				}
				instance_destroy()
			}
		}
		if collision_point(x+3,y+10,obj_wall,false,true) || collision_point(x-3,y+10,obj_wall,false,true)
		{
			xspd *=-1
			if bounce > 0
			{
				bounce--
				//dir = dir -180
				x+=lengthdir_x(xspd,dir)
				y+=lengthdir_y(yspd,dir)
			}
			else
			{
				for(var i = 5; i>0;i--)
				{
					with instance_create_depth(x,y,0,obj_dot_dir_life)
					{
						var newDir = other.dir + random_range(-50,50)
						var newSpd = random_range(other.spd-0.4,other.spd)
						color = other.col
						xacc = lengthdir_x(newSpd,newDir-180)
						yacc = lengthdir_y(newSpd,newDir-180)
						life = 20
						maxLife = life
					}
				}
				instance_destroy()
			}
		}
	}
}
