/// @description Insert description here
// You can write your code in this editor

if inc == true
{
	if alpha <= 0.5
	{
		alpha+=0.001	
	}
	else
	{
		inc = false
	}
}
else if inc == false
{
	if alpha > 0
	{
		alpha-=0.001	
	}
	else
	{
		inc = true
	}
}

draw_sprite_ext(spr_map_2_glow,0,x,y,1,1,0,c_white,alpha)
