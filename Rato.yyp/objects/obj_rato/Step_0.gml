//Rat movement

var spd = 2;
var key_right = keyboard_check(vk_right);
var key_left = keyboard_check(vk_left);
var key_down =  keyboard_check(vk_down);
var key_up =  keyboard_check(vk_up);


phy_position_x += (key_right - key_left) * spd;
phy_position_y += (key_down - key_up) * spd;