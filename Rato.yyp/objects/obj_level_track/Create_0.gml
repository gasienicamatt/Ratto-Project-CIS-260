/// @description Insert description here
// You can write your code in this editor

buildCol = true;

//Get player position for calculations
var pX = obj_player.phy_position_x;
var pY = obj_player.phy_position_y;
var pPrevX = obj_player.phy_position_xprevious;
var pPrevY = obj_player.phy_position_yprevious;

//Calculate which "tile" the player is on
//Room tiles are the exact incremental tile size so 32x32
//Horizontal fits well into the game's resolution, 640px, but vertical,360, needs to be increased a bit to 
//384px to fit nicely on the grid
roomTileX = floor(pX/640);
roomTileY = floor(pY/384);

//Zoom in/out
/*
var cam = view_camera[0];

var cam_w = camera_get_view_width(cam);
var cam_h = camera_get_view_height(cam);

var zoom_factor = 2;

camera_set_view_size(cam, cam_w * zoom_factor, cam_h * zoom_factor);*/