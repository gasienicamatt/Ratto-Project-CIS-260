/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer

bashed = false
push = 1
slowdown = 1
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
phy_fixed_rotation = true
hitting = false //check if it's being hit
hp = 200 //hp
maxHp = hp+random_range(50,200) //starting hp
dmg = 0.1 // dmg done to player
spd = 0.3 // speed
dir=random_range(0,360) // set random direction
face = 1 // direction facing


name = "[c_lime]slime" // hp description
port = spr_port_slime1 // hp portrait

rand = random_range(0.1,1)
gold = floor(maxHp*rand)