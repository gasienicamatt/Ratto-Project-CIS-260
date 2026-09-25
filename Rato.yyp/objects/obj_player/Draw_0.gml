depth =-y;

scr_draw_shadow(sprite_width,10,c_black,0.5);
if (obj_weapon_pointer.x < x)
{
	face = -1;
}
else
{
	face = 1;	
}

draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1);