depth=-y;
draw_circle(x,y,rad,false);

rad-=decay;

if rad < 0 instance_destroy();