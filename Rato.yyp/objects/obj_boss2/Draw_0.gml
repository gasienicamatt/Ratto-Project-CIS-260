/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
//update depth and draw self
left = bbox_left
right = bbox_right
top = bbox_top+23
bottom = bbox_bottom-8
depth =-y
draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)


mix = clamp(1-(hp*2/maxHp),0,0.4)
audio_sound_pitch(mus_unheard_final,0.4-(mix/2))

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

if hp <= 0
{
	//die
	with instance_create_depth(x,y,0,obj_gold)
	{
		gold = other.gold
	}
	with obj_enemy_bullet
	{
		instance_destroy()	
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
	audio_stop_sound(mus_unheard_final)
	instance_destroy()
}

if hp < maxHp/2
{
	draw_sprite_ext(sprite_index,-1,x,y,1,1,0,c_red,0.3)
}

draw_set_color(c_red)
//draw_rectangle(left,top,right,bottom,true)