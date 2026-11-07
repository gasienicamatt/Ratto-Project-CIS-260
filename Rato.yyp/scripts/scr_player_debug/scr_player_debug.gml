function scr_player_debug()
{
	if keyboard_check_pressed(ord("R"))
	{
		if global.setSwordLoops > 20
		{
			global.setSwordLoops=5;
		}
		else
		{
			global.setSwordLoops+=1;
		}
		room_restart();	
	}
	
	if keyboard_check_pressed(ord("E"))
	{
		global.xp += 1;	
	}

	if keyboard_check_pressed(ord("M"))
	{
		room_goto(rm_worldmap);	
	}
}