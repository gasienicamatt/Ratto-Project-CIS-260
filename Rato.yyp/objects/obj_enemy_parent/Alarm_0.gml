/// @description Insert description here
// You can write your code in this editor

if object_index == obj_enemy_spider
{
	if spd !=0
	{
		spd = 0
		alarm[0] = 120
		dir=random_range(0,360)
	}
	else
	{
		spd = random_range(1.5,2)	
		alarm[0] = random_range(50,170)
		dir=random_range(0,360)
	}
}
else
{
	alarm[0] = random_range(20,200)
	dir=random_range(0,360)
}