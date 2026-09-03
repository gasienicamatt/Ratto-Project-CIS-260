/// @description Insert description here
// You can write your code in this editor

draw_set_alpha(1)
draw_set_color(c_red)
draw_sprite(spr_birds,-1,x,y)

y=ystart+xrad*sin(2*t);
x=xstart+yrad*sin(t+pi/2);


//show_debug_message("Y:" + string(y)+"X:" + string(x))

t += dt;
if (t >= 2*pi) 
{
  t -= 2*pi;
}

draw_set_alpha(1)