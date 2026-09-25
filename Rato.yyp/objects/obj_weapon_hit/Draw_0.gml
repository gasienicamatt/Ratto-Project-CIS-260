opacity -= 0.02;
depth = -99999;
if opacity <=0
{
	instance_destroy();	
}
else
{
	draw_sprite_ext(sprite_index,0,x,y,opacity,opacity,0+(opacity*100),c_white,opacity);	
}