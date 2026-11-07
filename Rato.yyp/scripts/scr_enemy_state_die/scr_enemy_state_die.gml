function scr_enemy_state_die()
{

	with instance_create_depth(x,y,0,obj_enemy_corpse)
	{
		sprite_index = other.death_sprite;
		face = 	0;
	}
	for (var i=0;i<floor(random_range(0,10));i++)
	{
		instance_create_depth(x+floor(random_range(-10,10)),y+floor(random_range(-10,10)),depth,obj_cheese);
	}
	
	if instance_exists(obj_player)
	{
		obj_player.add_xp(experience);	
	}
	instance_destroy();
}