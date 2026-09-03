/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer

dir = 90

bashed = false
push = 0
slowdown = 1
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
phy_fixed_rotation = true
hitting = false //check if it's being hit
hp = 40000 //hp
face = 1
maxHp = hp //starting hp
dmg = 2 // dmg done to player
spd = 0
alarm[2] = 10 //set turn around timer
rand = floor(random_range(1,4.99))
//dir=random_range(0,360) // set random direction

name = "[c_orange]Bucket of Sand" // hp description
port = spr_port // hp portrait

rand = random_range(0.1,1)
gold = floor(maxHp*rand)


chance1 = 99

obj1 = obj_enemy_snake2

//randomize enemy
rand = random_range(0,100)
if rand >= chance1
{
	instance_create_depth(x,y,0,obj1)
	instance_destroy()
}
else
{
	
}