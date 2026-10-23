function scr_player_draw()
{
	//update depth each frame
	depth =-y;

	//draw the round shadow under the charcater
	//scr_draw_shadow(sprite_width,10,c_dkgray,1);
	
	//face towards mouse
	if instance_exists(obj_weapon_pointer)
	{
		face = (obj_weapon_pointer.x < x) ? -1 : 1;
	}

	//Pick which sprite to draw
	
	if obj_player_movementoval.alarm[0] !=-1
	{
		sprite_index = spr_mouse_hurt;
		if obj_player_movementoval.phy_speed_x < 0
		{
			face = -1;	
		}
		else
		{
			face = 1;
		}
	}
	else
	{
		if instance_exists(obj_weapon_pointer)
		{
			face = (obj_weapon_pointer.x < x) ? -1 : 1;
		}
		sprite_index = spr_mouse;	
	}

	//draw the charcater
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1);
	
	//check for movement and animate accordingly
	scr_controls();
	
	if (key_right || key_left || key_up || key_down)
	{
		image_speed = base_image_speed;		
	}
	else
	{
		image_index = 0;
		image_speed = 0;
	}
}