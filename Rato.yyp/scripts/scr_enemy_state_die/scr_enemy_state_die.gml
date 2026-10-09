function scr_enemy_state_die()
{

	with instance_create_depth(phy_position_x,phy_position_y,0,obj_enemy_corpse)
	{
		sprite_index = other.death_sprite;
		face = 	0;
	}
	instance_destroy();
}