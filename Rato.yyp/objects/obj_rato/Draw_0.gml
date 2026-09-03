/// @description Insert description here
// You can write your code in this editor

depth = -y

if !instance_exists(obj_enemy_parent)
{
	draw_set_color(c_fuchsia)
	draw_set_alpha((global.sineWave+1)/2)
	draw_arrow(10,45,0,45,5)
}

draw_set_alpha(1)
//screen shake
if !instance_exists(obj_camera)
{
	if alarm_get(0) !=-1
	{
		camera_set_view_pos(view_camera[0], 0+random_range(0,1), 0+random_range(0,1));
	}
	else
	{
		camera_set_view_pos(view_camera[0], 0, 0);
	}
}


//shadow 
draw_set_color(c_black)
draw_set_alpha(1)

if alarm_get(0)==-1 && instance_exists(enemyTarget)
{	
	enemyHp = enemyTarget.hp / enemyTarget.maxHp
}
if alarm_get(9)==-1
{
	draw_set_color(c_aqua)
	draw_set_alpha(0.5)
	draw_ellipse(bbox_left+3,bbox_bottom-3,bbox_right-1,bbox_bottom+1,false)
	draw_set_alpha(1)
	if start == true
	{
		//attack
		if keyboard_check_pressed(ord("A"))
		{
			instance_create_depth(x,y,0,obj_rato_hit)
			sword = true
			playHit = true
		}
		if keyboard_check(ord("A"))
		{
			
			sword = true
			//alarm[10] = 60
			
		}
		if keyboard_check_released(ord("A"))
		{
			//alarm[10] = -1
			blockSword = false
			sword = false
		}
	}

	if sword == true
	{ 
		if global.map_num == 1
		{
			draw_sprite_ext(spr_stick,1,x,y-5,face*global.swordHeight,1*global.swordWidth,0,c_white,1)	
		}
		else
		{
			draw_sprite_ext(spr_knife,1,x,y-5,face*global.swordHeight,1*global.swordWidth,0,c_white,1)	
		}
	}
	else
	{
		if global.map_num == 1
		{
			draw_sprite_ext(spr_stick,0,x,y-5,face*global.swordWidth,1*global.swordHeight,0,c_white,1)	
		}
		else
		{
			draw_sprite_ext(spr_knife,0,x,y-5,face*global.swordWidth,1*global.swordHeight,0,c_white,1)	
		}
	}
	

	spd = global.spdBase + (global.spdLvl*0.03)
	if alarm_get(0)==-1
	{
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
		else
		{
			xspd = 0	
		}
		if keyboard_check(vk_down)
		{
			yspd = 1
		}
		else if keyboard_check(vk_up)
		{
			yspd = -1
		}
		else
		{
			yspd = 0	
		}
	}

	dir=point_direction(x,y,x+xspd,y+yspd)
	draw_sprite_ext(sprite_index,-1,round(x),round(y),face,1,0,c_white,1)

	//debug shit
	if mouse_wheel_up()
	{
		//global.swordHeight+=1
	}
	if mouse_wheel_down()
	{
		//global.swordWidth+=1
	}
	//check for gold pickups
	if instance_exists(obj_gold)
	{
		for (var i = 0;i<instance_number(obj_gold);i++)
		{
			var inst = instance_find(obj_gold,i);
			if rectangle_in_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom,bbox_left,bbox_bottom-5,bbox_right,bbox_bottom)
			{
				if audio_is_playing(snd_pickup)
				{
					audio_stop_sound(snd_pickup)	
				}
				audio_play_sound(snd_pickup,0,false)
				global.gold += inst.gold
				goldamount = inst.gold
				goldVisible = true
				alarm[8] = 120
				
				with instance_create_depth(inst.x,inst.y,inst.depth,obj_pickuptext)
				{
					text = string(other.goldamount)+"G"
					spdx = 0
					spdy = -0.3
					color = c_yellow
				}
				
				with(inst)
				{
					instance_destroy()	
				}
			}
		}
	}
	//check for key
	if instance_exists(obj_key)
	{
		for (var i = 0;i<instance_number(obj_key);i++)
		{
			var inst = instance_find(obj_key,i);
			if rectangle_in_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom,bbox_left,bbox_bottom-5,bbox_right,bbox_bottom) && inst.pickable == true
			{
				if audio_is_playing(snd_pickup)
				{
					audio_stop_sound(snd_pickup)	
				}
				
				with instance_create_depth(inst.x,inst.y,inst.depth,obj_pickuptext)
				{
					text = "+1 KEY"
					spdx = 0
					spdy = -0.3
					color = c_yellow
				}
				
				audio_play_sound(snd_pickup,0,false)
				with(inst)
				{
					instance_destroy()	
				}
				//add lvl to finished levels
				global.keys ++
				//global.gold += 100
				goldVisible = true
				alarm[8] = 120
				ds_list_add(global.completed_levels,room)
			}
		}
	}
	
	if instance_exists(obj_crown)
	{
		for (var i = 0;i<instance_number(obj_crown);i++)
		{
			var inst = instance_find(obj_crown,i);
			if rectangle_in_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom, bbox_left,bbox_bottom-10,bbox_right,bbox_bottom) && inst.pickable == true
			{
				if audio_is_playing(snd_pickup)
				{
					audio_stop_sound(snd_pickup)	
				}
				audio_play_sound(snd_pickup,0,false)
				with(inst)
				{
					instance_destroy()	
				}
				//add lvl to finished levels
				global.map_num++
				ds_list_add(global.completed_levels,room)
			}
		}
	}
	
	if instance_exists(obj_sword)
	{
		for (var i = 0;i<instance_number(obj_sword);i++)
		{
			var inst = instance_find(obj_sword,i);
			if rectangle_in_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom, bbox_left,bbox_bottom-10,bbox_right,bbox_bottom) && inst.pickable == true
			{
				if audio_is_playing(snd_pickup)
				{
					audio_stop_sound(snd_pickup)	
				}
				audio_play_sound(snd_pickup,0,false)
				with(inst)
				{
					instance_destroy()	
				}
			}
		}
	}
	
	if instance_exists(obj_shield)
	{
		for (var i = 0;i<instance_number(obj_shield);i++)
		{
			var inst = instance_find(obj_shield,i);
			if rectangle_in_rectangle(inst.bbox_left,inst.bbox_top,inst.bbox_right,inst.bbox_bottom,bbox_left,bbox_bottom-10,bbox_right,bbox_bottom) && inst.pickable == true
			{
				if audio_is_playing(snd_pickup)
				{
					audio_stop_sound(snd_pickup)	
				}
				audio_play_sound(snd_pickup,0,false)
				with(inst)
				{
					instance_destroy()	
				}
				//add lvl to finished levels
				global.map_num++
				if instance_exists(obj_door)
				{
					obj_door.image_index = 1
				}
				ds_list_add(global.completed_levels,room)
				global.shield = true
			}
		}
	}
	
	if instance_exists(obj_enemy_rock3)
	{
		for (var i = 0;i<instance_number(obj_enemy_rock3);i++)
		{
			var inst = instance_find(obj_enemy_rock3,i);
			if point_distance(x,y,inst.x,inst.y) < 20
			{
				obj_rato.hp -= 0.01	
				
				//damage player
				with instance_create_depth(x+random_range(-5,5),y-random_range(2,6),0,obj_dot)
				{
					color = c_aqua
					yacc = random_range(0.25,0.1)
				}	
				/*if !audio_is_playing(snd_hurt)
				{
					audio_play_sound(snd_hurt,0,false)	
				}*/
			}
		}
	}
	
	//check all enemy instances for collision between player and their sword
	if instance_exists(obj_enemy_parent)
	{
		for (var i = 0;i<instance_number(obj_enemy_parent);i++)
		{
			draw_set_alpha(1)
			draw_set_color(c_lime)
			var inst = instance_find(obj_enemy_parent,i);
			lastHitEnemyX = inst.x
			lastHitEnemyY = inst.y
			if sword == true
			{
				
				//draw_rectangle(x,y-5-(1*global.swordWidth),x+(sprite_get_width(spr_knife)*global.swordHeight)*face,y-5+(1*global.swordWidth),true)	
				
			}
			if  alarm_get(2) ==-1 && keyboard_check(ord("S")) && !keyboard_check(ord("A")) && rectangle_in_rectangle(x+(2*face),y-15,x+(8*face),y-5,inst.left,inst.top,inst.right,inst.bottom) && global.shield == true  && sword!=true
			{
				
				with instance_create_depth(x+(10*face),y-10,0,obj_dot_dir_life)
				{
					var newDir = 90 +(90*other.face) + random_range(-30,30)
					var newSpd = random_range(1,1.8)
					color = c_aqua
					xacc = lengthdir_x(newSpd,newDir-180)
					yacc = lengthdir_y(newSpd,newDir-180)
					life = 20
					maxLife = life
				}
				with instance_create_depth(x+(10*face),y-10,0,obj_dot_dir_life)
				{
					var newDir = 90 +(90*other.face) + random_range(-30,30)
					var newSpd = random_range(1,1.8)
					color = c_aqua
					xacc = lengthdir_x(newSpd,newDir-180)
					yacc = lengthdir_y(newSpd,newDir-180)
					life = 20
					maxLife = life
				}
				with instance_create_depth(x+(10*face),y-10,0,obj_dot_dir_life)
				{
					var newDir = 90 +(90*other.face) + random_range(-30,30)
					var newSpd = random_range(1,1.8)
					color = c_aqua
					xacc = lengthdir_x(newSpd,newDir-180)
					yacc = lengthdir_y(newSpd,newDir-180)
					life = 20
					maxLife = life
				}
				
				inst.bashed = true
				
				if audio_is_playing(snd_plink)
				{
					audio_stop_sound(snd_plink)	
				}
				audio_play_sound(snd_plink,0,false)
				audio_sound_gain(snd_plink,0.1,0)
				audio_sound_gain(snd_plink,0,200)
				stamina = 0
				keyboard_key_release(ord("S"))
			}
			if  sword == true && rectangle_in_rectangle(x,y-5-(1*global.swordWidth),x+(sprite_get_width(spr_knife)*global.swordHeight)*face,y-5+(1*global.swordWidth),inst.left,inst.top,inst.right,inst.bottom)
			{
				//damage enemy
				if playHit == true
				{
					for(var i = floor(random_range(5,10.99));i>0;i--)
					{
						with instance_create_depth(inst.x,inst.y-random_range(2,6),0,obj_dot)
						{
							color = c_red	
							xacc = random_range(-1,1)
							x+=xacc
						}
					}
					if inst.alarm[3] ==-1
					{
						//rewrite once push is removed // REMOVE
					}
					
					inst.hp-= (global.attBase + (global.attLvl*0.5))*(global.attLvl+10)
				}
				else
				{
					inst.hp-= global.attBase + (global.attLvl*0.5)
				}
				
				inst.alarm[1]=10
				inst.hitting = true
				inst.slowdown = 0.2
				inst.image_speed = 0.02
			
				//show enemy damage bar
				enemyTarget = inst
				enemyName = inst.name;
				enemyHp = inst.hp / inst.maxHp
				enemyPort = inst.port
				
				if playHit == true
				{
					audio_play_sound(snd_hit,0,false)
					audio_sound_pitch(snd_hit,0.5+(2-(enemyHp*2)))
					playHit = false
				}
				
				alarm[1]=300
			}
			else
			{
				inst.slowdown = 1
				inst.image_speed = 0.1
			}	
			
			//draw_rectangle(bbox_left+4,bbox_bottom-1,bbox_right-2,bbox_bottom+1,true)
			draw_set_color(c_orange)
			//draw_rectangle(inst.left,inst.top,inst.right,inst.bottom,true)
			//draw_rectangle(inst.left,inst.bottom-5,inst.right,inst.bottom,true)
			
		}
	}
	if audio_is_playing(snd_hurt)
	{
		sprite_index = spr_rato_hurt
	}
	else if instance_exists(obj_rato_hit)
	{
		image_speed=0.2
		sprite_index = spr_rato_hit	
	}
	else
	{
		sprite_index = spr_rato	
	}
	if instance_exists(obj_enemy_bullet)
	{
		for (var i = 0;i<instance_number(obj_enemy_bullet);i++)
		{
			var inst = instance_find(obj_enemy_bullet,i);
			
			//draw_circle(inst.x,inst.y,inst.size+1,false)
			//draw_rectangle(x+(2*face),y-15,x+(8*face),y-5,true)
			if  alarm_get(2) ==-1 && keyboard_check(ord("S")) && !keyboard_check(ord("A")) && rectangle_in_circle(x+(2*face),y-15,x+(8*face),y-5,inst.x,inst.y,inst.size+1) && global.shield == true  && sword!=true
			{
				for(var i = 5; i>0;i--)
				{
					with instance_create_depth(inst.x,inst.y,0,obj_dot_dir_life)
					{
						var newDir = 90 +(90*other.face) + random_range(-80,80)
						var newSpd = random_range(2,2.8)
						color = c_aqua
						xacc = lengthdir_x(newSpd,newDir-180)
						yacc = lengthdir_y(newSpd,newDir-180)
						life = 10
						maxLife = life
					}
				}
				
				if audio_is_playing(snd_plink)
				{
					audio_stop_sound(snd_plink)	
				}
				audio_play_sound(snd_plink,0,false)
				audio_sound_gain(snd_plink,0.1,0)
				audio_sound_gain(snd_plink,0,200)
				stamina -= staminaBulletLoss
				start = false
				alarm[11] = 10
				with(inst)
				{
					instance_destroy()	
				}
			}
			else
			{
				draw_set_color(c_red)
				//draw_ellipse(bbox_left+4,bbox_top+4,bbox_right-3,bbox_bottom-7,false)
				//draw_rectangle(bbox_left+5,bbox_top+7,bbox_right-4,bbox_bottom-8,false)
				//draw_circle(inst.x,inst.y,inst.size+1,false)
				
				if rectangle_in_circle(bbox_left+5,bbox_top+9,bbox_right-4,bbox_bottom-10,inst.x,inst.y,inst.size+1)
				{
				
					//damage player
					alarm[0]=10
					hp -= 10
					gpu_set_blendmode(bm_add); 
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
					draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
					gpu_set_blendmode(bm_normal); 
					
					
					if audio_is_playing(snd_hurt)
					{
						audio_stop_sound(snd_hurt)	
					}
					audio_play_sound(snd_hurt,0,false)
					
					direct = inst.dir
					
					
					for(var i = 30; i>0;i--)
					{
						with instance_create_depth(inst.x,inst.y,0,obj_dot_dir_life)
						{
							var newDir =  other.direct + random_range(-50,50)
							var newSpd = random_range(0.2,3)
							color = c_red
							xacc = lengthdir_x(newSpd,newDir-180)
							yacc = lengthdir_y(newSpd,newDir-180)
							life = 7
							maxLife = life
							depth = -9999
						}
					}
					
					with(inst)
					{
						instance_destroy()	
					}
				
				}
			}
		}
	}
	if hp <= 0
	{
		//die
		depth = -9999
		alarm[9] = 180
		audio_play_sound(snd_playerdeath,1,false)
		show_debug_message("gameover")
	}

	//movement starts updating after level delay
	if start == true
	{
		if  alarm_get(2) ==-1 && keyboard_check(ord("S")) && !keyboard_check(ord("A"))  && global.shield == true && sword!=true
		{
			draw_set_color(c_aqua)
			//draw_rectangle(x+(4*face),y-20,x+(8*face),y,false)
			draw_sprite_ext(spr_shieldbubble,0,x,y,1,1,0,c_white,1)
			stamina -= staminaLoss
		}
		if alarm_get(11) != -1  && keyboard_check(ord("S")) && global.shield == true
		{
			draw_sprite_ext(spr_shieldbubble,0,x,y,1*face,1,0,c_white,1)
		}
		if !(xspd ==0 && yspd==0) && !instance_exists(obj_rato_hit)
		{
			var mult = 1
			image_speed=0.2
			if keyboard_check(ord("D"))
			{
				var mult = 2	
				image_speed=0.4
			}
			phy_position_x+=lengthdir_x((global.spdBase + (global.spdLvl*0.03))*mult,dir)
			phy_position_y+=lengthdir_y((global.spdBase + (global.spdLvl*0.03))*mult,dir)
			
		}
		else
		{
			image_speed = 0
			image_index = 0
		}
	}

	//leave area
	if !keyboard_check(ord("S"))
	{
		if stamina < 100
		{
			stamina += staminaGain
		}
	}
	if stamina <=0
	{
		keyboard_key_release(ord("S"))	
		alarm[2] = 334
	}
	stamina = clamp(stamina,0,100)
}
else
{
	phy_active = false
	draw_sprite_ext(spr_rato_sleeping,0,x,y,face,1,-90,c_white,1)
	with instance_create_depth(random_range(x,x+sprite_height),y-4,0,obj_dot)
	{
		color = c_gray
		xacc = random_range(-0.2,0.2)
	}
}


//wipe gold on gameover
if alarm_get(9) = 90
{
	global.gold = 0	
}

//debug kill them all
if keyboard_check(vk_backspace)
{
	if instance_exists(obj_enemy_parent)
	{
		for (var i = 0;i<instance_number(obj_enemy_parent);i++)
		{
			var inst = instance_find(obj_enemy_parent,i);
			inst.hp -= 9999999999
		}
	}
}

playHit = false