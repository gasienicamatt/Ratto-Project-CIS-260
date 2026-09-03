/// @description Insert description here
// You can write your code in this editor
draw_set_color(c_white)
draw_set_halign(fa_left)
draw_text(1,0,string_hash_to_newline("ATT: " + string(global.attLvl * global.attBase) +" #HP: " + string(global.hpBase + (global.hpLvl*10))))