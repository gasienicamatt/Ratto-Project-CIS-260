function scr_enemy_state_die()
{

	with instance_create_depth(x,y,0,obj_enemy_corpse)
	{
		sprite_index = other.death_sprite;
		face = 	0;
	}
	
	if instance_exists(obj_player)
	{
		obj_player.add_xp(experience);	
	}
	instance_destroy();
}