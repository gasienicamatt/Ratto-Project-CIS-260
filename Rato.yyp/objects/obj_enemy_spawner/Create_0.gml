/// @description Insert description here
// You can write your code in this editor

//spawn enemies randomly
if spw_chancetodestroy !=0
{
	rand = random_range(0,1)
	if rand < spw_chancetodestroy
	{
		instance_destroy()	
	}
}


rand = floor(random_range(en_min,en_max+0.5))
for (var i = rand;i > 0;i--)
{
	xpos = random_range(bbox_left,bbox_right)
	ypos = random_range(bbox_top,bbox_bottom)
	instance_create_depth(xpos,ypos,0,en_type)
}

//destroy
instance_destroy()