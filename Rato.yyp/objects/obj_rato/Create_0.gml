/// @description Insert description here
// You can write your code in this editor
start = false
alarm[11] = global.startTimer
bashed = false

xspd = 0
yspd = 0

blockSword = false
spd = global.spdBase
face = 1
sword = false
playHit = false
hp = global.hpBase + (global.hpLvl*1)
maxHp = hp
goldVisible = false
stamina = 100
staminaGain = 0.3
staminaLoss = 0.5
staminaBulletLoss = 15
lastHitEnemyX = 0
lastHitEnemyY = 0

phy_fixed_rotation = true
image_speed = 0
image_index = 0

enemyName = "";
enemyHp = 0; //percentage
enemyPort = spr_enem //portrait
enemyTarget = 0 // keep enemy in memory

textEnemyName = scribble("","somethingsomethingdefault"+string(date_get_second(date_current_datetime()))+string(random(100)))
	.align(fa_left, fa_bottom)
	.wrap(85)
	.line_height(7,8)
	.blend(c_white,1)
	.starting_format("fnt",c_white)

scribble_anim_wobble(90,0.02)
scribble_anim_shake(2,0.05)