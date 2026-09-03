/// @description Insert description here
// You can write your code in this editor

if ds_list_find_index(global.completed_levels,id) !=-1
{
	instance_destroy()
}

alpha = 1
start = false
alarm[11] = global.startTimer

bashed = false
push = 0
slowdown = 1
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
phy_fixed_rotation = true
hitting = false //check if it's being hit
hp = 1 //hp
maxHp = hp //starting hp
dmg = 0// dmg done to player
spd = 0 // speed
alarm[0] = 20 //set turn around timer
dir=0 // set random direction
face = 1 // direction facing


spawn_dust = true
name = "[c_lime]wall" // hp description
port = spr_port_slime1 // hp portrait

rand = random_range(0.1,1)
gold = floor(maxHp*rand)