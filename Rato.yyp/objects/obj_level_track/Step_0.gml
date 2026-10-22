/// @description Insert description here
// You can write your code in this editor
//Get camera and set cm movement speed
var cam = view_camera[0];
var camSpd = 0.2;

//Get player position for calculations
var pX = obj_player.phy_position_x;
var pY = obj_player.phy_position_y;
var pPrevX = obj_player.phy_position_xprevious;
var pPrevY = obj_player.phy_position_yprevious;

//Calculate which "tile" the player is on
//Room tiles are the exact incremental tile size so 32x32
//Horizontal fits well into the game's resolution, 640px, but vertical,360, needs to be increased a bit to 
//384px to fit nicely on the grid
var roomTileX = floor(pX/640);
var roomTileY = floor(pY/384);
//Calculate the tile that the player was on last frame
var roomPrevTileX = floor(pPrevX/640);
var roomPrevTileY = floor(pY/384);

//Calculate the x,y origin of the room tile for the camera movement, there's a slight offset added to the vertical
var camTarX = 640 * (roomTileX);
var camTarY = 384 * (roomTileY)+12;

// Current camera position
var camCurX = camera_get_view_x(cam);
var camCurY = camera_get_view_y(cam);
    
// 5. Linear Interpolate current position to target position
var newCamX = lerp(camCurX, camTarX, camSpd);
var newCamY = lerp(camCurY, camTarY, camSpd);


//Move the camera
camera_set_view_pos(cam, newCamX, newCamY);