/// @description Insert description here
// You can write your code in this editor
draw_set_color(c_yellow)
draw_set_halign(fa_left)
draw_set_alpha(1)


draw_text(camera_get_view_x(view_camera[0])+1,camera_get_view_y(view_camera[0])+85,string(global.gold)+"G")
draw_healthbar(camera_get_view_x(view_camera[0])+1,camera_get_view_y(view_camera[0])+86,camera_get_view_x(view_camera[0])+20,camera_get_view_y(view_camera[0])+88,(hp/maxHp)*100,c_gray,c_red,c_white,0,true,false)

if global.shield==true
{
	if  alarm_get(2) ==-1
	{
		draw_sprite(spr_rato_shield,0,camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0])+15)	
		draw_healthbar(camera_get_view_x(view_camera[0])+1,camera_get_view_y(view_camera[0])+84,camera_get_view_x(view_camera[0])+20,camera_get_view_y(view_camera[0])+85,stamina,c_black,c_aqua,c_aqua,0,true,false)	
	}
	else
	{
		draw_sprite_ext(spr_rato_shield,0,camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0])+15,1,1,0,c_red,0.3)	
		draw_healthbar(camera_get_view_x(view_camera[0])+1,camera_get_view_y(view_camera[0])+84,camera_get_view_x(view_camera[0])+20,camera_get_view_y(view_camera[0])+85,stamina,c_black,c_gray,c_gray,0,true,false)	
	}
}

//draw ui
if enemyName != "" && enemyHp > 0
{
	textEnemyName.overwrite(enemyName)
	textEnemyName.blend(c_black,1)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+84)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+85)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+86)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+81,camera_get_view_y(view_camera[0])+84)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+81,camera_get_view_y(view_camera[0])+86)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+82,camera_get_view_y(view_camera[0])+84)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+82,camera_get_view_y(view_camera[0])+85)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+82,camera_get_view_y(view_camera[0])+86)
	textEnemyName.blend(c_white,1)
	textEnemyName.overwrite(enemyName)
	textEnemyName.draw(camera_get_view_x(view_camera[0])+81,camera_get_view_y(view_camera[0])+85)
	
	draw_rectangle_color(camera_get_view_x(view_camera[0])+79,camera_get_view_y(view_camera[0])+85,camera_get_view_x(view_camera[0])+160,camera_get_view_y(view_camera[0])+89,c_black,c_black,c_black,c_black,false)	
	//hp
	draw_healthbar(camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+86,camera_get_view_x(view_camera[0])+159,camera_get_view_y(view_camera[0])+88,enemyHp*100,c_black,c_red,c_white,0,true,false)	
	draw_set_color(c_dkgray)
	draw_set_alpha(0.1)
	draw_rectangle(camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+88,camera_get_view_x(view_camera[0])+79+(round(80*enemyHp)),camera_get_view_y(view_camera[0])+88,false)	
	draw_set_color(c_white)
	draw_set_alpha(0.3)
	//draw_set_alpha(1)
	draw_rectangle(camera_get_view_x(view_camera[0])+80,camera_get_view_y(view_camera[0])+86,camera_get_view_x(view_camera[0])+79+(round(80*enemyHp)),camera_get_view_y(view_camera[0])+86,false)	
	draw_sprite(enemyPort,0,camera_get_view_x(view_camera[0])+70,camera_get_view_y(view_camera[0])+89)
}