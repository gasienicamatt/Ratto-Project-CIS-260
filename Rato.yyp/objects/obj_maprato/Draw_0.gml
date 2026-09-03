/// @description Insert description here
// You can write your code in this editor

//draw_set_font(fnt_Ratto)
phy_fixed_rotation = true
depth = -y
if !instance_exists(obj_lockpick_minigame)
{
	if keyboard_check(ord("A"))
	{
		if global.map_num == 1
		{
			draw_sprite_ext(spr_stick,1,x,y-5,(face*global.swordHeight)*0.5,(1*global.swordWidth)*0.5,0,c_white,1)
		}
		else
		{
			draw_sprite_ext(spr_knife,1,x,y-5,(face*global.swordHeight)*0.5,(1*global.swordWidth)*0.5,0,c_white,1)
		}
	}
	else
	{
		if global.map_num == 1
		{
			draw_sprite_ext(spr_stick,0,x,y-5,(face*global.swordWidth)*0.5,(1*global.swordHeight)*0.5,0,c_white,1)	
		}
		else
		{
			draw_sprite_ext(spr_knife,0,x,y-5,(face*global.swordWidth)*0.5,(1*global.swordHeight)*0.5,0,c_white,1)	
		}
	}
	draw_sprite_ext(sprite_index,-1,x,y,face,1,0,c_white,1)

	var xspd = 0
	var yspd = 0

	spd = global.spdBase + (global.spdLvl*0.03)

	if keyboard_check(vk_right)
	{
		xspd = 1
		face = 1	
	}
	else if keyboard_check(vk_left)
	{
		xspd = -1
		face = -1	
	}
	if keyboard_check(vk_down)
	{
		yspd = 1	
	}
	else if keyboard_check(vk_up)
	{
		yspd = -1
	}

	dir=point_direction(x,y,x+xspd,y+yspd)

	//movement
	if !(xspd ==0 && yspd == 0)
	{
	    phy_position_x+=lengthdir_x(spd,dir)
	    phy_position_y+=lengthdir_y(spd,dir)
		movement_secret = 0
		step++
	}
	else
	{
		step = 0	
	}
	
	//step sound
	if step > stepMax
	{
		audio_stop_sound(snd_step)
		audio_play_sound(snd_step,1,false)
		audio_sound_pitch(snd_step,random_range(0.8,1.2))
		step = 0	
	}
	
	//teleport
	var over = false
	if instance_exists(obj_map_level)
	{
		for (var i = 0;i<instance_number(obj_map_level);i++)
		{
			var inst = instance_find(obj_map_level,i);
			//draw_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom,true)
		
			if point_in_rectangle(x,y,inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom)
			{
				over = true
				name = inst.name
				if keyboard_check_pressed(ord("A"))
				{
					global.xpos = x
					global.ypos = y
					global.last_zone = room
					room_goto(inst.target)
				}
			}
		}	
	}
	if instance_exists(obj_map_level_unlockable)
	{
		for (var i = 0;i<instance_number(obj_map_level_unlockable);i++)
		{
			var inst = instance_find(obj_map_level_unlockable,i);
			//draw_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom,true)
		
			if point_in_rectangle(x,y,inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom)
			{
				over = true
				if global.keys < inst.keys_needed
				{
					name = "need " +string(inst.keys_needed) +"[spr_unlockedui,0]"
				}
				else
				{
					name = string(inst.name)
				}
				if keyboard_check_pressed(ord("A")) && global.keys >= inst.keys_needed
				{
					global.xpos = x
					global.ypos = y
					global.last_zone = room
					room_goto(inst.target)
				}
			}
		}	
	}
	if instance_exists(obj_map_level_lockpick)
	{
		for (var i = 0;i<instance_number(obj_map_level_lockpick);i++)
		{
			var inst = instance_find(obj_map_level_lockpick,i);
			//draw_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom,true)
		
			if point_in_rectangle(x,y,inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom)
			{
				if ds_list_find_index(global.completed_levels,inst.target) ==-1
				{
					over = true
					if global.lockpicks < 1
					{
						name = "Lockpicks needed"
					}
					else
					{
						name = "Press 'A' to begin lockpicking"
					}
					if keyboard_check_pressed(ord("A")) && global.lockpicks >= 1
					{
						global.xpos = x
						global.ypos = y
						global.last_zone = room
						pass_room = inst.target 
						with instance_create_depth(0,0,0,obj_lockpick_minigame)
						{
							rm = other.pass_room	
						}
					}
				}
				else
				{
					over = true
					name = string(inst.name)
					if keyboard_check_pressed(ord("A"))
					{
						global.xpos = x
						global.ypos = y
						global.last_zone = room
						room_goto(inst.target)
					}
				}
			}
		}	
	}
	if instance_exists(obj_map_nextmap)
	{
		for (var i = 0;i<instance_number(obj_map_nextmap);i++)
		{
			var inst = instance_find(obj_map_nextmap,i);
			if point_in_rectangle(x,y,inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom)
			{
				global.xpos = inst.xpos
				global.ypos = inst.ypos
				global.last_zone = inst.rm
			
				room_goto(inst.rm)
			}
		}
	}

	if over == true
	{
		var xpos = 80
		var ypos = 1
		mapRatoText.overwrite(name)
		mapRatoText.blend(c_dkgray,1)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos-1,camera_get_view_y(view_camera[0])+ypos-1)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos-1,camera_get_view_y(view_camera[0])+ypos)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos-1,camera_get_view_y(view_camera[0])+ypos+1)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos,camera_get_view_y(view_camera[0])+ypos-1)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos,camera_get_view_y(view_camera[0])+ypos+1)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos+1,camera_get_view_y(view_camera[0])+ypos-1)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos+1,camera_get_view_y(view_camera[0])+ypos)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos+1,camera_get_view_y(view_camera[0])+ypos+1)
		mapRatoText.blend(c_white,1)
		mapRatoText.overwrite(name)
		mapRatoText.draw(camera_get_view_x(view_camera[0])+xpos,camera_get_view_y(view_camera[0])+ypos)	
	}


	if global.keys !=0
	{
		mapRatoUI.overwrite(string(global.keys)+"[spr_unlockedui,0]"+"#"+"[c_yellow]"+string(global.gold)+"G")
		//draw_text(1,72,string(global.keys)+" keys")
	}
	else
	{
		mapRatoUI.overwrite("[c_yellow]"+string(global.gold)+"G")
	}
	mapRatoUI.blend(c_gray,1)
	mapRatoUI.draw(camera_get_view_x(view_camera[0])+2,camera_get_view_y(view_camera[0])+91)
	mapRatoUI.draw(camera_get_view_x(view_camera[0])+1,camera_get_view_y(view_camera[0])+91)
	mapRatoUI.draw(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0])+91)
	mapRatoUI.draw(camera_get_view_x(view_camera[0])+2,camera_get_view_y(view_camera[0])+90)
	mapRatoUI.draw(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0])+90)
	mapRatoUI.draw(camera_get_view_x(view_camera[0])+2,camera_get_view_y(view_camera[0])+89)
	mapRatoUI.draw(camera_get_view_x(view_camera[0])+1,camera_get_view_y(view_camera[0])+89)
	mapRatoUI.draw(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0])+89)
	mapRatoUI.blend(c_white,1)
	mapRatoUI.draw(camera_get_view_x(view_camera[0])+1,camera_get_view_y(view_camera[0])+90)
	//draw_healthbar(1,86,20,88,(hp/maxHp)*100,c_gray,c_red,c_white,0,true,false)

	//debug

	if keyboard_check(vk_backspace)
	{
		room_goto(rm_fight_debug)
	}
	if keyboard_check(vk_enter)
	{
		global.gold +=5000000
		global.attLvl += 1
		global.spdLvl = 20
		global.hpLvl += 1
		global.lckLvl += 1
		global.defLvl += 1
		global.keys = 99
		global.map_num = 12
		global.bunbun = true
		global.shield = true
		global.lockpicks = 10
	}

	//secret on map 1
	if room == rm_map_1
	{
		//draw_rectangle(95,27,146,51,true)
		if point_in_rectangle(x,y,95,27,146,51)
		{
			//show_debug_message("Teleport in: "+ string((1000 - movement_secret)/60)+"s")
			movement_secret++
			if movement_secret == 500
			{
				global.xpos = x
				global.ypos = y
				global.last_zone = room
				room_goto(rm_secret_1)
			}
		}
	}
}