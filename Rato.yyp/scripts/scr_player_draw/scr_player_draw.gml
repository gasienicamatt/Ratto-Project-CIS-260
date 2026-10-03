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

	//draw the charcater
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1);
	
	//check for movement and animate accordingly
	var key_right = keyboard_check(vk_right);
	var key_left = keyboard_check(vk_left);
	var key_down =  keyboard_check(vk_down);
	var key_up =  keyboard_check(vk_up);
	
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