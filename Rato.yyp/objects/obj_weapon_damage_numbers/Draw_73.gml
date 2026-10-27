//[fnt_kiwi_shadow][scale,2][white][alpha<1>][wave][rainbow]

text = "[alpha,"+string(alpha)+"][fnt_kiwi_shadow][wave]"+txtEffect+string(dmg);

myText = scribble(text);


//scr_draw_reset();
y--;

if point_distance(xstart,ystart,x,y) > killTimer
{
	instance_destroy();	
}

myText.draw(x,y);