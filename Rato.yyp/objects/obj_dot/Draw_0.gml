/// @description Insert description here
// You can write your code in this editor

draw_set_alpha(life/maxLife)
draw_set_color(color)
draw_rectangle(x,y,x,y,false)
y-=spd + yacc
x+=xacc
xacc *=0.95

life--

if life <=0
{
	instance_destroy()	
}

draw_set_alpha(1)