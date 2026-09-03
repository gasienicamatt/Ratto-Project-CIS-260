/// @description Insert description here
// You can write your code in this editor
depth = 0
image_speed = 0
if ds_list_find_index(global.completed_levels,target) !=-1
{
	draw_sprite_ext(sprite_index,image_index,x,y,1,1,0,c_white,1)
}