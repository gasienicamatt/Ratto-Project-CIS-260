function scr_player_draw()
{
	depth =-y;

	scr_draw_shadow(sprite_width,10,c_dkgray,1);
	
	if instance_exists(obj_weapon_pointer)
	{
		face = (obj_weapon_pointer.x < x) ? -1 : 1;
	}

	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1);
}