/// @description Insert description here
// You can write your code in this editor
scr_controls();

scr_int_playermovement();

//camera script
scr_cam_gridfollow(self,640,360,true)

//Go into nearest door
if instance_exists(obj_int_door_up)
{
	var nearestdoor = instance_nearest(phy_position_x,phy_position_y,obj_int_door_up)
	if point_distance(nearestdoor.x,nearestdoor.y,x,y) < 64
	{
		targetInst = noone;
		drawUp = true;
		if key_interact_pressed
		{
			for (var i = 0; i < instance_number(obj_int_door_target); i++) 
			{
			    var inst = instance_find(obj_int_door_target, i);
    
			    // Use floor() because image_index can be a decimal (e.g., 2.4)
			    if (floor(inst.image_index) == nearestdoor.targetID) 
				{
			        targetInst = inst;
			        break;
			    }
			}
			
			with (obj_weapon)
			{
				instance_destroy();	
			}
			with (obj_weapon_store)
			{
				instance_destroy();		
			}
			with (obj_weapon_holder_store)
			{
				instance_destroy();		
			}
			with (obj_weapon_dir_store)
			{
				instance_destroy();		
			}
			
			phy_position_x = targetInst.x;
			phy_position_y = targetInst.y;
			
			scr_sword_rubbery_store();
		}
	}
	else
	{
		drawUp = false;
	}
}
else
{
	drawUp = false;
}

if instance_exists(obj_trig_add_length)
{
	price = 10;
	price_increase = 1.5;
	lengthLevel = global.setSwordLoops-2;

	calcPrice = price *  lengthLevel;
	calcPrice = 10;
	var nearestdoor = instance_nearest(phy_position_x,phy_position_y,obj_trig_add_length)
	if point_distance(nearestdoor.x,nearestdoor.y,x,y) < 64
	{
		drawUse = true
		if key_interact_pressed
		{
			if global.cheese >= calcPrice
			{
				global.cheese -= calcPrice; 
				scr_sword_add_segment_store();
			}
			else
			{
					
			}
		}
	}
	else
	{
		drawUse = false;	
	}
}

if mouse_check_button_pressed(mb_left)
{
	if sheath == true
	{
		sheath = false;	
	}
	else
	{
		sheath = true;	
	}
}

