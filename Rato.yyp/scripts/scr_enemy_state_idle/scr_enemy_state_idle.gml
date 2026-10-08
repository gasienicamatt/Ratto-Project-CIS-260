function scr_enemy_state_idle(instanceName)
{
	if instanceName == object_get_name(obj_enemy_sheep)
	{
		scr_enemy_idle_peaceful_roam();
	}
}