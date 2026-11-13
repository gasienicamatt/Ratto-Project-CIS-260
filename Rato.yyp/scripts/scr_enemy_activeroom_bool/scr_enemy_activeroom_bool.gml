// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_enemy_activeroom_bool()
{
	if (instance_exists(obj_player))
	{
		pX = x;
		pY = y;
	
		//check which room the enemy is inside
		roomTileX = floor(pX/640);
		roomTileY = floor(pY/384);
		
		//Camera inside tile
		playerTileX = floor(obj_player.x/640);
		playerTileY = floor(obj_player.y/384);
	
		if (roomTileX == playerTileX && roomTileY == playerTileY)
		{
			return true;
		}
		else
		{
			return false;	
		}
	}
	else
	{
		return false;	
	}
}