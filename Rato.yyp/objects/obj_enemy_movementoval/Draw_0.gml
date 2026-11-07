
//draw_sprite_ext(sprite_index,0,x,y,image_xscale,image_yscale,0,c_white,1);

//physics_draw_debug();

scr_draw_reset();
if instance_exists(enemyId)
{
	if enemyId.object_index != obj_enemy_mole
	{
		draw_sprite(sprite_index,-1,x,y);
	}
	else
	{
		//draw_set_font(fnt_kiwi);
		//draw_text(x,y-40,string(id));
	}

	if enemyId.object_index == obj_enemy_mole && enemyId.collide == false
	{
		draw_sprite(sprite_index,-1,x,y);
	}
}