/// @description Insert description here
// You can write your code in this editor

if collision_point(x,y,obj_wall,false,true)
{
	instance_destroy()	
}

yacc = random_range(0.01,0.075)
xacc = random_range(-0.03,0.03)
ceiling = ystart - random_range(2,40)
opacity = random_range(0.1,0.8)
life = random_range(300,900)
maxLife = life
spd = random_range(0.05,0.2)
color = c_white
//depth = -999
