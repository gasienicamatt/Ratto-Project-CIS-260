/// @description Insert description here
// You can write your code in this editor

if collision_point(x,y,obj_wall,false,true)
{
	instance_destroy()	
}

rotate = 0
ceiling = ystart - random_range(16,32)
opacity = random_range(0.1,0.8)
life = random_range(40,120)
maxLife = life
spd = random_range(0.05,0.2)
color = c_gray
//depth = -999
