/// @description Insert description here
// You can write your code in this editor
//draw_sprite(spr_uitemp,0,0,90)

global.sineWave = Amp*sin(current_time/Freq);

show_debug_message("MAp #:" + string(global.map_num))

/*
draw_set_color(c_black)
draw_set_alpha(1)
draw_sprite_ext(spr_cursor,-1,mouse_x,mouse_y,1,1,0,c_white,1)
/*