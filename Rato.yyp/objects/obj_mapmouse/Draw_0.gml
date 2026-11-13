draw_self();

var inst = instance_position(mouse_x, mouse_y, obj_map_spot);

if (inst !=noone)
{

	text = "[fnt_kiwi_shadow][scale,2][fa_center][pulse]"+string(inst.targetName);
	myText = scribble(text);
	myText.draw(x,y);
}