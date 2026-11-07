//[fnt_kiwi_shadow][scale,2][white][alpha<1>][wave][rainbow]


text = "[fnt_kiwi_shadow][rainbow][scale,2][fa_center][c_aqua][wave]LVL UP!";

myText = scribble(text);


//scr_draw_reset();
y-=1;

if point_distance(xstart,ystart,x,y) > killTimer
{
	instance_destroy();	
}

myText.draw(x,y);