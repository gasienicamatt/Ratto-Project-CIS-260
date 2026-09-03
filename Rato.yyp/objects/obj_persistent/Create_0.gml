/// @description Insert description here
// You can write your code in this editor

alarm[0] = 1

scribble_font_set_default("fnt");

draw_set_font(fnt)
//create esc string

Amp = 1; //Wave height
Freq = 400  //How much to increase the waves amplitude by (in px)

global.sineWave = Amp*sin(current_time/Freq);

image_speed = 0.1

global.gold = 0
global.keys = 0
global.lockpicks = 0

global.startTimer = 30

//stats

//cam
global.camera_follow = true
global.camx = 0
global.camy = 0

//lvl completion

global.completed_levels = ds_list_create()

//ds_list_find_index()

//def
//rng

global.attBase = 1
global.spdBase = 0.5
global.hpBase = 30
//global.swordBase = 0.1
global.lckBase = 0.1
//global.defBase = 1

global.attLvl = 1
global.spdLvl = 1
global.hpLvl = 1
global.swordLvl = 0
global.swordLengthLvl = 0
global.lckLvl = 1
global.defLvl = 1

global.swordWidth = 1
global.swordHeight = 1.3

//abilities
//global.spell1 = false
//global.buns = 0 // hp item
//global.manabuns = 0 //mana item
global.shield = false
global.sword = false
//global.surfing = false // surfing board for reaching flooded areas

//smithing unlocked
global.bunbun = false

//last visited island
global.last_zone = rm_map_1
global.xpos = 20
global.ypos = 70

//islands unlocked
global.map_num = 1; //when goes up you unlock new maps
global.level_num = 0; //when goes up you unlock new levels
