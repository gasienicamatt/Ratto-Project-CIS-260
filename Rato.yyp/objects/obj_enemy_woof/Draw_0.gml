/// @description Insert description here
// You can write your code in this editor

//update depth and draw self
left = bbox_left-2
right = bbox_right+2
top = bbox_top+12
bottom = bbox_bottom+2
depth =-y
draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)

//check for being hit
if hitting == true
{
	//turn white on hit
	gpu_set_blendmode(bm_add); 
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)	
	gpu_set_blendmode(bm_normal); 
}

//draw_rectangle(camera_get_view_x(view_camera[0])+5,camera_get_view_y(view_camera[0])+15,camera_get_view_x(view_camera[0])+159,camera_get_view_y(view_camera[0])+75,true)
if point_in_rectangle(x,y,camera_get_view_x(view_camera[0])+5,camera_get_view_y(view_camera[0])+5,camera_get_view_x(view_camera[0])+155,camera_get_view_y(view_camera[0])+85)
{
	if wait == -1
	{
		if point_distance(x,y,randx,randy) > 5
		{
			
			dir = point_direction(x,y,randx,randy)
			//update position
			phy_position_x+=lengthdir_x(spd*slowdown,dir)
			phy_position_y+=lengthdir_y(spd*slowdown,dir)
		}
		else
		{
			wait = 60	
		}
	}
	else
	{
		wait-=200
		if wait <=0
		{
			wait = -1
			randx = camera_get_view_x(view_camera[0])+random(320)
			randy = camera_get_view_y(view_camera[0])+random(180)
		}
	}
}
else
{	
	//"bounce" off edges
	if point_in_rectangle(x,y,camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+160,camera_get_view_y(view_camera[0])+90)
	{
		randx = camera_get_view_x(view_camera[0])+random(320)
		randy = camera_get_view_y(view_camera[0])+random(180)
		dir = point_direction(x,y,obj_rato.x,obj_rato.y)
		phy_position_x+=lengthdir_x(spd*slowdown,dir)
		phy_position_y+=lengthdir_y(spd*slowdown,dir)
		//face*=-1
		alarm[0] = random_range(60,200)
	}
}

if hp <= 0
{
	//die
	with instance_create_depth(x,y,0,obj_gold)
	{
		gold = other.gold
	}
	for(var i = floor(random_range(5,20.99));i>0;i--)
	{
		with instance_create_depth(x,y-random_range(2,6),0,obj_dot)
		{
			color = c_red	
			xacc = random_range(-1,1)
			x+=xacc
		}
	}
	audio_play_sound(snd_death,0,false)
	instance_destroy()
}

/*
with instance_create_depth(x+random_range(-8,8),y+random_range(-2,2),depth+2,obj_dot_dir)
{
	color = c_dkgray
}
with instance_create_depth(x+random_range(-8,8),y-9,depth+2,obj_dot)
{
	color = c_red
}
with instance_create_depth(x+random_range(-8,8),y-4,depth+2,obj_dot)
{
	color = c_orange
}
with instance_create_depth(x+random_range(-8,8),y-1,depth+2,obj_dot)
{
	color = c_yellow
}*/