function scr_enemy_state_idle()
{
	if object_get_name(object_index) == object_get_name(obj_enemy_sheep)
	{
		scr_enemy_idle_peaceful_roam();
	}
	else if object_get_name(object_index) == object_get_name(obj_enemy_mole)
	{
		scr_enemy_state_mole_check()
	}
	
}