phy_fixed_rotation = true;
depth = -y;
image_speed = 0.1;
hit = false;

dmgStack = 0;
dmgTimer = -10;
showBarTimer =0;
maxHp = hp;
state = scr_enemy_state_idle;
deathState = scr_enemy_state_die;

timer1 = 0;
timer2 = 0;
timer3 = 0;

xTarget = 0;
yTarget = 0;
spd = 0;


//create movement collission
with instance_create_depth(x,y,0,obj_enemy_movementoval)
{
	other.myOval = id;
	friction = other.friction;
	phy_linear_damping = other.phy_linear_damping;
	enemyId = other.id;	
	enemyWidth = other.sprite_width;
	enemyHeight = other.sprite_height;
	physics_set_density(id, physics_get_density(other.id));
	phy_active = false;
	phy_active = true;
}