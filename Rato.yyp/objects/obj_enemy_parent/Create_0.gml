/// @description Insert description here
// You can write your code in this editor

//set movement to false before the timer expires/ set timer/ set anim to 0
start = false
alarm[11] = global.startTimer
image_speed = 0

//shield bash//Remove after bubble shield implementation
bashed = false

//pushing enemy around // Remove after bump is introduce or rework into it
push = 1
fly = 0

// get dimensions of the bounding box
left = bbox_left
right = bbox_right
top = bbox_top
bottom = bbox_bottom

//fix rotation so the sprite doesn't have a seizure
phy_fixed_rotation = true

//check if hit
hitting = false

//slowdown
slowdown = 1

//set turn around timer
alarm[0] = 20

//set random movement direction
dir=random_range(0,360)

//set gold amount
gold = floor(hp*random_range(goldMin,goldMax))

//randomize enemy
if randomize1 == true
{
	rand = random_range(0,100)
	if rand < chance1
	{
		//do not touch
	}
	else if rand >= chance1 && rand < chance2
	{
		instance_create_depth(x,y,0,obj1)
		instance_destroy()
	}
	else if (rand >= chance2 && rand < chance3)
	{
		instance_create_depth(x,y,0,obj2)
		instance_destroy()
	}
	else if (rand >= chance3)
	{
		instance_create_depth(x,y,0,obj3)
		instance_destroy()
	}
	else
	{
		//throw a big fat error
		show_debug_message("ERROR")
	}
	show_debug_message("chance: " +string(rand))
}