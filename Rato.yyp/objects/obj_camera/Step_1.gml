/// @description Insert description here
// You can write your code in this editor
/*
if instance_exists(obj_rato) && global.camera_follow == true
{
	if global.camera_follow == true
	{
		if !instance_exists(obj_camera_edge)
		{
			//align camera horizontally
			if obj_rato.x-80 <= 0
			{
				xpos = 0
			}
			else if obj_rato.x+80 >= room_width
			{
				xpos = room_width-160
			}
			else
			{
				xpos = obj_rato.x - 80
			}
			//align vertically
			if obj_rato.y-45 <= 0
			{
				ypos = 0
			}
			else if obj_rato.y+45 >= room_height
			{
				ypos = room_height-90
			}
			else
			{
				ypos = obj_rato.y - 45
			}
		}
		else
		{
			if obj_camera_edge.image_xscale == 1 && obj_camera_edge.image_yscale == 1
			{
				xpos = obj_camera_edge.bbox_right-160
				ypos = obj_camera_edge.bbox_bottom-90
			}
			else
			{
				//al;ign to camera object
				//align camera horizontally
				if obj_rato.x-80 <= obj_camera_edge.x
				{
					xpos = obj_camera_edge.x
				}
				else if obj_rato.x+80 >= obj_camera_edge.bbox_right
				{
					xpos = obj_camera_edge.bbox_right-160
				}
				else
				{
					xpos = obj_rato.x - 80
				}
				//align vertically
				if obj_rato.y-45 <= obj_camera_edge.y
				{
					ypos = obj_camera_edge.y
				}
				else if obj_rato.y+45 >= obj_camera_edge.bbox_bottom
				{
					ypos = obj_camera_edge.bbox_bottom-90
				}
				else
				{
					ypos = obj_rato.y - 45
				}
			}
		}
	}
	else
	{
		ypos = global.camx
		xpos = global.camy
	}
	if instance_exists(obj_rato)
	{
		with obj_rato
		{
			if alarm_get(0) !=-1
			{
				other.shake = true
			}
			else
			{
				other.shake = false
			}
		}
	}
	else
	{
		shake = false	
	}
	if shake == true
	{
		camera_sets_view_pos(view_camera[0], xpos+random_range(0,1), ypos+random_range(0,1));
	}
	else
	{
		camera_set_view_pos(view_camera[0], xpos, ypos);
	}
}*/

var offset = 15
if instance_exists(obj_rato)
{
	if obj_rato.enemyName != ""
	{
		dist = point_distance(obj_rato.x,obj_rato.y,obj_rato.lastHitEnemyX,obj_rato.lastHitEnemyY)/2
		dir = point_direction(x,y,obj_rato.lastHitEnemyX,obj_rato.lastHitEnemyY)
		dir = point_direction(obj_rato.x,obj_rato.y,obj_rato.x + lengthdir_x(dist,dir),obj_rato.y + lengthdir_y(dist,dir))
		
		x=obj_rato.x + lengthdir_x(dist,dir)
		y=obj_rato.y + lengthdir_y(dist,dir)
			
		
		show_debug_message("should work idk")
	}
	else
	{
		dir = point_direction(x,y,obj_rato.x+ (obj_rato.xspd*offset),obj_rato.y+ (obj_rato.yspd*offset))
		if point_distance(x,y,obj_rato.x+ (obj_rato.xspd*offset),obj_rato.y+ (obj_rato.yspd*offset)) >1
		{
			x+=lengthdir_x(0.8,dir)
			y+=lengthdir_y(0.8,dir)
		}
		else
		{
			x = obj_rato.x+ (obj_rato.xspd*offset)
			y = obj_rato.y+ (obj_rato.yspd*offset)	
		}
	}
	//x = obj_rato.x + (obj_rato.xspd*offset)
	//y = obj_rato.y + (obj_rato.yspd*offset)
	
}

