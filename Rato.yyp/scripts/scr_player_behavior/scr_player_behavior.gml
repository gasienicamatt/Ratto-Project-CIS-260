function scr_player_behavior()
{
	if (hp <=0)
	{
		scr_player_death();	
	}
	
	if mouse_check_button_pressed(mb_left)
	{
		sheath = !sheath;	
	}
}