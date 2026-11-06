
if instance_exists(obj_player)
{
	depth = obj_player.depth -1;	
}

var dist = offset; // Distance from the object
var rot = point_direction(x,y,mouse_x,mouse_y);

//if the ball is not the first ball do not draw it
if(parent !=1)
{
	if (count > (floor(global.setSwordLoops/2))&& phy_speed>10)
	{
		instance_create_depth(x,y,0,obj_weapon_trail);
	}
		
	var len = 10;
	var dir = point_direction(0, 0, phy_speed_x, phy_speed_y);

	if !(obj_player.sheath == true)
	{
		if count ==1
		{
			
		}
		else if count == 2
		{
			draw_sprite_ext(spr_sword_handle,0,x,y,1,1,image_angle+180,c_white,1)
		}
		else if count == instance_number(obj_weapon)
		{
			draw_sprite_ext(spr_swordcap,0,x,y,1,1,image_angle+180,c_white,1);
		}
		else
		{
			draw_sprite_ext(spr_sword,0,x,y,1,1,image_angle+180,c_white,1);
		}
		//draw_set_colour(c_aqua);
		//draw_circle(x,y,3,false);
	}

	scr_draw_reset();
	
}

//draw mouse hand in place of the first sphere 
if (count == 1) 
{
	depth -=2;
	if obj_player.sheath == true
	{
		if count == 1
		{
			draw_set_colour(c_aqua);
			draw_sprite(spr_mouse_hand,0,obj_player.x,obj_player.y-10);
		}
	}
	else
	{
		draw_sprite(spr_mouse_hand,0,x,y);
	}
}

//if you want this part of the weapon to sink
if (obj_player.sheath == true)
{
	//contract
	//move each ball towards the holder if it's far away
	if point_distance(x,y,obj_weapon_holder.x,obj_weapon_holder.y) > 250
	{
		// Calculate the new X and Y coordinates around the object
		var rot2 = point_direction(x,y,obj_weapon_holder.x,obj_weapon_holder.y);
		var px = lengthdir_x(20, rot2);
		var py = lengthdir_y(20, rot2);
		physics_apply_force(phy_com_x, phy_com_y,px, py);
	}
	//snap each ball to the center when it gets close to it
	else
	{
		phy_position_x = obj_weapon_holder.x;
		phy_position_y = obj_weapon_holder.y;
	}
}
else
{
	// Calculate the new X and Y coordinates around the object
	
	//var rotOffset = (instance_number(obj_weapon) -count+1);
	var mouseAngle = point_direction(obj_weapon_holder.phy_position_x,obj_weapon_holder.phy_position_y,mouse_x,mouse_y);
	var mouseDist = count * global.swordJointOffset;
	
	var targX =obj_weapon_holder.phy_position_x + lengthdir_x(mouseDist,mouseAngle);
	var targY =obj_weapon_holder.phy_position_y + lengthdir_y(mouseDist,mouseAngle);
	rot = point_direction(obj_weapon_holder.phy_position_x,obj_weapon_holder.phy_position_y,targX,targY);
	
	//Draw the tip of the weapon
	/*
	if count == instance_number(obj_weapon)
	{
		draw_circle_colour(targX,targY,3,c_red,c_red,false);
	}
	*/
	if point_distance(phy_position_x,phy_position_y,targX,targY) >10
	{
		//Strong Force
		var px = lengthdir_x(15, rot);
		var py = lengthdir_y(15, rot);
		physics_apply_force(phy_com_x, phy_com_y, px, py);
	}
	else
	 {
		if phy_speed < 0.1
		{
			var px = lengthdir_x(1, rot);
			var py = lengthdir_y(1, rot);
			physics_apply_force(phy_com_x, phy_com_y, px, py);
		}
		else
		{
			//Weak force
			var px = lengthdir_x(10, rot);
			var py = lengthdir_y(10, rot);
			physics_apply_force(phy_com_x, phy_com_y, px, py);
		}
	}
	
}

//draw debug order
if keyboard_check(ord("E"))
{
	draw_set_alpha(1);
	draw_set_font(fnt_kiwi);
	draw_set_colour(c_white);
	draw_text(x+lengthdir_x(20+(count*10), rot),y+lengthdir_y(20+(count*10), rot),string(count));
}