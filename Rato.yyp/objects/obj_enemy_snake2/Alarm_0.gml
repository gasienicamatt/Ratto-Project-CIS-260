/// @description Insert description here
// You can write your code in this editor
alarm[0] = random_range(20,200)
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