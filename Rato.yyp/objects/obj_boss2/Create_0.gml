/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer
alarm[3] = 120

bashed = false
push = 0
slowdown = 1
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
phy_fixed_rotation = true
hitting = false //check if it's being hit
hp = 10000 //hp
maxHp = hp //starting hp
dmg = 3 // dmg done to player
spd = 0 // speed
alarm[0] = 20 //set turn around timer
dir=random_range(0,360) // set random direction
face = 1 // direction facing


name = "Vein Protector" // hp description
port = spr_port // hp portrait

rand = random_range(0.1,1)
gold = floor(maxHp*rand)


chance1 = 90
chance2 = 98

/*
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
	
}*/