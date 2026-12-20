/// @description Insert description here
// You can write your code in this editor
draw_self();

var suckRange = 60;

if instance_exists(obj_player)
{
	if state != "fall"
	{
		if point_distance(x,y,obj_player.x,obj_player.y) <= suckRange
		{
			scr_phys_move_towards_point(self,spd,obj_player.x,obj_player.y);	
			spd+=spd_incr_suck;
		}
		else
		{
			phy_speed_x = 0;
			phy_speed_y = 0;
		}
	}
	else
	{
		var TargX = lengthdir_x(spd2,randDir);
		var TargY = lengthdir_y(spd2,randDir);
		scr_phys_move_towards_point(self,spd2,TargX,TargY);	
		
		spd2 *=0.97;
		if spd2 < 0.05 || point_distance(x,y,obj_player.x,obj_player.y) <= suckRange
		{
			state = "nah";	
		}
	}
}