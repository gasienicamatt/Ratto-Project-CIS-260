/// @description Insert description here
// You can write your code in this editor
if instance_exists(obj_rato)
{

	maximum = point_distance(x,y,obj_rato.xstart,obj_rato.ystart)
	current = point_distance(x,y,obj_rato.x,obj_rato.y)
	mix = clamp(current*3/maximum,0.5,1)
	audio_sound_pitch(mus_boss1_loop,mix)
}