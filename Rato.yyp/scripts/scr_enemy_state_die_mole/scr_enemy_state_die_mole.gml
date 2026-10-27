function scr_enemy_state_die_mole()
{

	with instance_create_depth(phy_position_x,phy_position_y,0,obj_enemy_corpse)
	{
		image_speed = 0.2;
		sprite_index = other.death_sprite;
		face = 	0;
	}
	instance_destroy();
}