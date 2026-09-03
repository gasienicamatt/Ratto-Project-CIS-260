/// @description Insert description here
// You can write your code in this editor

alph=clamp(life/maxLife,0,opacity)
rotate +=1
draw_set_color(color)
draw_sprite_ext(spr_wallbit,0,x,ceiling,1,1,rotate,c_white,alph)
ceiling += yacc + random_range(0.1,0.4)
x+=xacc + random_range(-0.01,0.01)
xacc *=0.99
yacc *=0.999

life--
if life <=0 
{
	instance_destroy()	
}

draw_set_alpha(1)