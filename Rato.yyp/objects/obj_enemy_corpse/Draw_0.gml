draw_sprite_ext(sprite_index,-1,x,y,1,1,0,c_white,1);

if image_index >  image_number - 6
{
	if sprite_index == spr_enemy_mole_death
	{
		depth = -y+20;	
	}		
	else
	{
		image_speed = 0.2;	
	}
}

if sprite_index == spr_enemy_mole_death
{
	image_speed = 0.8;
}	

if scr_enemy_activeroom_bool() == false
{
	instance_destroy();	
}