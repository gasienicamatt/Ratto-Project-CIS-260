function scr_player_debug()
{
	//DEBUG
	
	//Restart the room
	if keyboard_check_pressed(ord("R"))
	{
		room_restart();	
	}
	
	//Add segment when + is pressed
	if keyboard_check_pressed(187)
	{
		scr_sword_add_segment();
	}
	
	//Remove segment when - is pressed
	if keyboard_check_pressed(189)
	{
		scr_sword_remove_segment();
	}
	
	//Add xp
	if keyboard_check_pressed(ord("E"))
	{
		global.xp += 1;	
	}

	//Go to map
	if keyboard_check_pressed(ord("M"))
	{
		room_goto(rm_worldmap);	
	}
	
	//Draw physics debug on P press
	var key_down = keyboard_check_pressed(ord("P"))
	
	if (key_down)
	{
		showPhysDebug *=-1;
	}

	draw_set_color(c_orange);
	if (showPhysDebug == 1) physics_draw_debug();
}