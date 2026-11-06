//[fnt_kiwi_shadow][scale,2][white][alpha<1>][wave][rainbow]


text = "[fnt_kiwi_shadow][fa_center][c_aqua][wave]+"+string(xp)+"XP";

myText = scribble(text);


//scr_draw_reset();
y+=0.4;

if point_distance(xstart,ystart,x,y) > killTimer
{
	instance_destroy();	
}

myText.draw(x,y);