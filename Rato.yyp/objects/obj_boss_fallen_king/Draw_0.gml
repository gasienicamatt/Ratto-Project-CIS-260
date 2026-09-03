/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
dir = point_direction(x,y,obj_rato.x,obj_rato.y)
event_inherited();

var rn = random_range(-1,2)

hp -= 0.05


if obj_rato.hp <=0
{
	state = 5	
}
switch(state)
{
	case 0: // fight starts do nothing
	break;
	
	case 1: // roaming
	roam -=1
	spd = 0.2
	if roam < 0
	{
		alarm[2] = 60
		spd = 0
		state = 0
	}
	break;
	
	case 2: //attack
	break;
	
	case 3: //far attack
	break;
	
	case 4: //teleport
	break;
	
	case 5: //go back to post
	dir = point_direction(x,y,xstart,ystart)
	break;
}
