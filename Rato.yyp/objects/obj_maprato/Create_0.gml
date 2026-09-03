// @description Insert description here
// You can write your code in this editor
spd = global.spdBase + (global.spdLvl*0.03)
over = false
face = 1
name = "[c_red]LOL ERROR"
movement_secret = 0 //secret 1 var
step = 0// step sound var
stepMax = 18

mapRatoText = scribble("","uniquethingmapratolel"+string(date_get_second(date_current_datetime()))+string(random(100)))
	.align(fa_center, fa_top)
	.wrap(200)
	.line_height(7,8)
	.blend(c_white,1)
	.starting_format("fnt",c_white)
	
mapRatoUI = scribble("","mapratouidefault"+string(date_get_second(date_current_datetime()))+string(random(100)))
	.align(fa_left, fa_bottom)
	.wrap(200)
	.line_height(7,8)
	.blend(c_white,1)
	.starting_format("fnt",c_white)
	
scribble_anim_wave(1, 0.6, 0.1)

image_speed = 0.2

phy_position_x = global.xpos
phy_position_y = global.ypos