draw_self();

var inst = instance_position(mouse_x, mouse_y, obj_map_spot);

if (inst !=noone)
{
	draw_set_font(fnt_kiwi);
	draw_text_transformed(x,y,inst.targetName,2,2,20);
}