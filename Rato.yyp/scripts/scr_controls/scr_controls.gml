// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_controls()
{
	key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
	key_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
	key_down =  keyboard_check(vk_down) || keyboard_check(ord("S"));
	key_up =  keyboard_check(vk_up)|| keyboard_check(ord("W"));
	
	key_interact_pressed = keyboard_check_pressed(ord("E"));
	
	key_right_pressed = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
	key_left_pressed = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
	key_down_pressed =  keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
	key_up_pressed =  keyboard_check_pressed(vk_up)|| keyboard_check_pressed(ord("W"));
}