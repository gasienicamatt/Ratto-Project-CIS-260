/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer

bashed = false
push = 2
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
spd = random_range(0.02,0.08) // speed
alarm[0] = 20 //set turn around timer
dir=random_range(0,360) // set random direction
face = 1 // direction facing


name = "[c_aqua]Aqua Cat slime" // hp description
port = spr_port_slime2 // hp portrait

rand = random_range(0.3,0.5)
gold = floor(maxHp*rand)