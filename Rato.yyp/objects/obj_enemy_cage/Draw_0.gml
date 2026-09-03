/// @description Insert description here
// You can write your code in this editor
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
	global.bunbun = true
	audio_play_sound(snd_death,0,false)
	instance_destroy()
}

