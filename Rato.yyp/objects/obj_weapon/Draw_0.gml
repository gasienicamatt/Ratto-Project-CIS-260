
var dist = offset; // Distance from the object
var rot = point_direction(x,y,obj_weapon_dir.px,obj_weapon_dir.py);

if (count == 1) draw_sprite_ext(spr_mouse_hand,0,x+lengthdir_x(3,rot),y+lengthdir_y(3,rot),1,1,0,c_gray,1);

if(parent !=1 && count!=1)
{
	if (count > (floor(global.setSwordLoops/2))&& phy_speed>10)
	{
		instance_create_depth(x,y,0,obj_weapon_trail);
	}
		
	var len = 10;
	var dir = point_direction(0, 0, phy_speed_x, phy_speed_y);
	//draw_line_width_colour(x,y,x+lengthdir_x(len,dir),y+lengthdir_y(len,dir),1,c_red,c_fuchsia);
	
	draw_set_colour(rand_col);
	//draw_line_width_colour(x,y,parent.x,parent.y,5,rand_col,rand_col);
	draw_circle(x,y,3,false);
	
	//draw_circle(parent.x,parent.y,3,false);
	scr_draw_reset();
	
}

if (count == 1) draw_sprite(spr_mouse_hand,0,x,y);


//physics_draw_debug();
	
	
//draw text
if keyboard_check(ord("E"))
{
	draw_set_alpha(1);
	draw_set_font(fnt_kiwi);
	draw_set_colour(c_white);
	draw_text(x+lengthdir_x(20+(count*10), rot),y+lengthdir_y(20+(count*10), rot),string(count));
}

// Draw a circle or point at that position
draw_set_color(c_white);

//if you want this part of the weapon to sink
if mouse_check_button(mb_left)
{
	if point_distance(x,y,obj_weapon_holder.x,obj_weapon_holder.y) > 250
	{
		var rot2 = point_direction(x,y,obj_weapon_holder.x,obj_weapon_holder.y);
		// Calculate the new X and Y coordinates around the object
		var px = lengthdir_x(20, rot2);
		var py = lengthdir_y(20, rot2);
		physics_apply_force(phy_com_x, phy_com_y,px, py);
	}
	else
	{
		phy_position_x = obj_weapon_holder.x;
		phy_position_y = obj_weapon_holder.y;
	}
}
else
{
	// Calculate the new X and Y coordinates around the object
	var px = lengthdir_x(15, rot);
	var py = lengthdir_y(15, rot);
	physics_apply_force(phy_com_x, phy_com_y, px, py);
}