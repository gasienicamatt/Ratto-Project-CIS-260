/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer

bashed = false
push = 3
slowdown = 1
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
phy_fixed_rotation = true
hitting = false //check if it's being hit
hp = 2000 //hp
maxHp = hp //starting hp
dmg = 0.5 // dmg done to player
spd = random_range(0.02,0.08) // speed
alarm[0] = 20 //set turn around timer
dir=random_range(0,360) // set random direction
face = 1 // direction facing


name = "[wave][c_red]R[c_green]G[c_blue]B[rainbow]ird" // hp description
port = spr_port_slime1 // hp portrait

rand = random_range(0.1,1)
gold = floor(maxHp*rand)


/*
chance1 = 97
chance2 = 99.9

obj1 = obj_enemy_slime2
obj2 = obj_enemy_slime3

//randomize enemy
rand = random_range(0,100)
if rand >= chance1 && rand < chance2 
{
	instance_create_depth(x,y,0,obj1)
	instance_destroy()
}
else if rand >= chance2
{
	instance_create_depth(x,y,0,obj2)
	instance_destroy()
}
else
{
	
}
*/