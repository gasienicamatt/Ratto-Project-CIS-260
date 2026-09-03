/// @description Insert description here
// You can write your code in this editor

if instance_exists(obj_rato) && alarm_get(0) == -1
{
	if point_in_rectangle(obj_rato.x,obj_rato.y,bbox_left,bbox_top,bbox_right,bbox_bottom)
	{
		if pressed == false
		{
			audio_play_sound(snd_click,1,false)
			pressed = true
			image_index = 1
			//if door exists add letter to password
			if instance_exists(target)
			{
				target.password += letter
			}
		}
	}
	else
	{
		if pressed == true
		{
			//audio_play_sound(snd_click,1,false)
			pressed = false	
			image_index = 0
		}
	}
}