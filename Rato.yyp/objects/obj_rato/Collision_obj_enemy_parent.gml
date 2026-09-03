/// @description Insert description here
// You can write your code in this editor
if other.dmg !=0 && alarm_get(9) ==-1 && other.alarm[3] == -1
{ 
	//damage player
	alarm[0]=3
	hp -= other.dmg
	gpu_set_blendmode(bm_add); 
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
	draw_sprite_ext(sprite_index,0,x,y,face,1,0,c_white,1)	
	gpu_set_blendmode(bm_normal); 
	if !audio_is_playing(snd_hurt)
	{
		audio_play_sound(snd_hurt,0,false)	
	}
}