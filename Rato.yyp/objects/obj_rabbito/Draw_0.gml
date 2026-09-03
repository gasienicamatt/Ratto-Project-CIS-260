/// @description Insert description here
// You can write your code in this editor
draw_self()
depth = -y

if !instance_exists(obj_enemy_cage)
{
	x-=2
	
	if x<390
	{
		instance_destroy()	
	}
}