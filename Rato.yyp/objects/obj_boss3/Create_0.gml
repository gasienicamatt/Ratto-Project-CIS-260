/// @description Insert description here
// You can write your code in this editor
start = true
alarm[11] = global.startTimer

alarm[4] = 40

bashed = false
push = 0
shoot = false

slowdown = 1
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom
phy_fixed_rotation = true
hitting = false //check if it's being hit
hp = 10000 //hp
maxHp = 10000 //starting hp
dmg = 0 // dmg done to player
spd = 0.02// speed
//alarm[0] = 20 //set turn around timer
dir=random_range(0,360) // set random direction
face = 1 // direction facing

name = "Mummy" // hp description
port = spr_port // hp portrait
gold = 100000