/// @description Insert description here
// You can write your code in this editor
if shoot == true
{
	for (var i = 0;i<10;i++)
	{
		if hp > maxHp/2
		{
			with instance_create_depth(x,y-5,other.depth+1,obj_enemy_bullet)
			{
				col = c_orange
				xspd = 0.5
				yspd = 0.5
				dir = other.dir +10*i
			}
		}
		else
		{
			with instance_create_depth(x,y-5,other.depth+1,obj_enemy_bullet)
			{
				col = c_orange
				xspd = 0.7
				yspd = 0.7
				dir = other.dir +10*i
				bounce = 3
				effect = "bounce"
			}
		}
	}
	dir += 10
	shoot = false
	alarm[4] = 40
}
else
{
	shoot = true
	alarm[4] = 40
}