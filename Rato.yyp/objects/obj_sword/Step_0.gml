if hurt_timer > 0
{
	hurt_timer--;	
}

if (collision_circle(x,y,4,obj_enemy_parent,false,true) && hurt_timer <=0 && phy_speed > 7)
{
	var enemy = collision_circle(x,y,4,obj_enemy_parent,false,true);
	enemy.hp -= phy_speed;
	instance_create_depth(x,y,0,obj_star);
	hurt_timer = 10;	
	show_debug_message("Star Spawned  x:"+string(x)+"  y:"+string(y)+"  spd" +string(phy_speed));
}