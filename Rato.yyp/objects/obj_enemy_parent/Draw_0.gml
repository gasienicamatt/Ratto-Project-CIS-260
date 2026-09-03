/// @description Insert description here
// You can write your code in this editor

//update depth and draw self
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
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
if start == true
{	
	//snake movement
	if movement == 1
	{
		dir = round(dir/90)*90
	}
	if alarm_get(3) ==-1
	{
		//image_speed = 0.2
		if point_in_rectangle(x,y,camera_get_view_x(view_camera[0])+5,camera_get_view_y(view_camera[0])+5,camera_get_view_x(view_camera[0])+155,camera_get_view_y(view_camera[0])+85)
		{
			//update position
			phy_position_x+=lengthdir_x(spd*slowdown,dir)
			phy_position_y+=lengthdir_y(spd*slowdown,dir)
		}
		else
		{	
			//"bounce" off edges
			if point_in_rectangle(x,y,camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0]),camera_get_view_x(view_camera[0])+160,camera_get_view_y(view_camera[0])+90)
			{
				dir = point_direction(x,y,obj_rato.x,obj_rato.y)
				phy_position_x+=lengthdir_x(spd*slowdown,dir)
				phy_position_y+=lengthdir_y(spd*slowdown,dir)
				//face*=-1
				alarm[0] = random_range(60,200)
			}
		}
	}
	else
	{
		draw_set_color(c_red)
		draw_set_valign(fa_center)
		draw_set_halign(fa_middle)
		draw_text(x,y,string(ceil(alarm_get(3)/60)))
	}
}

if bashed == true
{
	alarm[3] = 120
	bashed = false
}

if hp <= 0
{
	//die
	with instance_create_depth(x,y,0,obj_gold)
	{
		gold = other.gold
	}
	if deathDrop !=0
	{
		instance_create_depth(x,y,0,deathDrop)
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
	if sprite_index == spr_plague_mouse
	{
		instance_create_depth(x,y,0,obj_mousecorpse)	
	}
	instance_destroy()
}

