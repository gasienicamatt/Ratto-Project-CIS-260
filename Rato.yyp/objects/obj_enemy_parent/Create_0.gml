phy_fixed_rotation = true;
depth = -y;
image_speed = 0.1;

dmgStack = 0;
dmgTimer = -10;
showBarTimer =0;
maxHp = hp;

//create movement collission
with instance_create_depth(x,y,0,obj_enemy_movementoval)
{
	other.myOval = id;
	enemyId = other.id;	
	enemyWidth = other.sprite_width;
	enemyHeight = other.sprite_height;
}