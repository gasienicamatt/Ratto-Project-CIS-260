//Move enemy with the oval
if instance_exists(enemyId)
{
	if (image_xscale ==1)
	{
		image_xscale = floor(enemyWidth / 10);
		image_yscale = floor(enemyHeight / 10);
	}
	else
	{
		image_xscale = random_range(1,5);	
	}
	enemyId.phy_position_x = phy_position_x;
	enemyId.phy_position_y = phy_position_y+10;
	
	target_x = xstart + lengthdir_x(radius,angle);
	target_y = ystart + lengthdir_y(radius,angle);
	
	dir = point_direction(phy_position_x, phy_position_y, target_x, target_y);
	
	
	// 3. Break the force vector down into X and Y components
	var force_x = lengthdir_x(spd, dir);
	var force_y = lengthdir_y(spd, dir);

	// 4. Apply the force to the object's center of mass
	physics_apply_force(phy_com_x, phy_com_y, force_x, force_y);
	
	angle++;
	
}
else
{
	instance_destroy();	
}