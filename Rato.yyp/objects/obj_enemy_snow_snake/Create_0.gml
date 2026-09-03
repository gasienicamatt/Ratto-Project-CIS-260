/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer

image_speed = 0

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
face = 1
maxHp = hp //starting hp
dmg = 1 // dmg done to player
spd = random_range(0.1,0.3) // speed
alarm[0] = 20 //set turn around timer
rand = floor(random_range(1,4.99))
switch(rand)
{
	case 1:
	dir = 0 // right
	face = -1
	break;	
	
	case 2:
	dir = 90 // down
	break;
	
	case 3:
	dir = 180 // left
	face = 1
	break;
	
	case 4:
	dir = 270 //up
	break;
}
//dir=random_range(0,360) // set random direction

name = "[c_green]Snek" // hp description
port = spr_port_snake1 // hp portrait

rand = random_range(0.1,1)
gold = floor(maxHp*rand)


chance1 = 98

obj1 = obj_enemy_snow_snake2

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

alarm[2] = 60