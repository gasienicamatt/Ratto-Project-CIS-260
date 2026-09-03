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
hp = 9999999 //hp
maxHp = hp //starting hp
dmg = 2 // dmg done to player
spd = random_range(0.2,0.24) // speed
alarm[0] = 20 //set turn around timer
dir=random_range(0,360) // set random direction
face = 1 // direction facing


name = "[c_fuchsia]Stray Cat Slime" // hp description
port = spr_port_slime3 // hp portrait

rand = random_range(9.9,999)
gold = floor(maxHp*rand)