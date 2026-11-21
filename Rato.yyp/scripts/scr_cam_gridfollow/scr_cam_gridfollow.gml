// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_cam_gridfollow(object,camWidth,camHeight,instant)
{
	var cam = view_camera[0];
	var camSpd = 0.2;

	//Get player position for calculations
	var pX = object.phy_position_x;
	var pY = object.phy_position_y;
	var pPrevX = object.phy_position_xprevious;
	var pPrevY = object.phy_position_yprevious;

	//Calculate which "tile" the player is on
	//Room tiles are the exact incremental tile size so 32x32
	//Horizontal fits well into the game's resolution, 640px, but vertical,360, needs to be increased a bit to 
	//384px to fit nicely on the grid
	roomTileX = floor(pX/camWidth);
	roomTileY = floor(pY/camHeight);
	//Calculate the tile that the player was on last frame
	var roomPrevTileX = floor(pPrevX/camWidth);
	var roomPrevTileY = floor(pY/camHeight);
	
	//Calculate the x,y origin of the room tile for the camera movement, there's a slight offset added to the vertical
	var camTarX = camWidth * (roomTileX);
	var camTarY = camHeight * (roomTileY)+((camHeight - 360)/2);
		
	if instant !=true
	{
		// Current camera position
		var camCurX = camera_get_view_x(cam);
		var camCurY = camera_get_view_y(cam);
    
		// 5. Linear Interpolate current position to target position
		var newCamX = lerp(camCurX, camTarX, camSpd);
		var newCamY = lerp(camCurY, camTarY, camSpd);
	}
	else
	{
		var newCamX = camTarX
		var newCamY = camTarY
	}


	//Move the camera
	camera_set_view_pos(cam, newCamX, newCamY);
}