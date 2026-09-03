/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer

bashed = false
push = 1
wait = -1;
randx = camera_get_view_x(view_camera[0])+random(320)
randy = camera_get_view_y(view_camera[0])+random(180)

slowdown = 1
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
phy_fixed_rotation = true
hitting = false //check if it's being hit
hp = 5000 //hp
maxHp = hp //starting hp
dmg = 1 // dmg done to player
spd = random_range(0.2,0.3) // speed
alarm[0] = 20 //set turn around timer
dir=random_range(0,360) // set random direction
face = 1 // direction facing


name = "[c_green]incognito flops" // hp description
port = spr_port // hp portrait

rand = random_range(4,10)
gold = floor(maxHp*rand)

instance_create_depth(x,y,0,obj_enemy_flops3_fake)
instance_create_depth(x,y,0,obj_enemy_flops3_fake)
instance_create_depth(x,y,0,obj_enemy_flops3_fake)

/*
chance1 = 90
chance2 = 98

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