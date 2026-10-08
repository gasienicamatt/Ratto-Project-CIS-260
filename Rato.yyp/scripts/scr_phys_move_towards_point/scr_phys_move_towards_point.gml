function scr_phys_move_towards_point(objTarget,spd,xTarget,yTarget)
{	

	//xTarget = mouse_x;
	//yTarget = mouse_y;
	
	var dist = point_distance(objTarget.phy_position_x, objTarget.phy_position_y, xTarget, yTarget);

	if (dist > (spd+2)) 
	{
	    var dir = point_direction(objTarget.phy_position_x, objTarget.phy_position_y, xTarget, yTarget);
    
	    var velx = lengthdir_x(spd, dir);
	    var vely = lengthdir_y(spd, dir);
    
	    // Apply the velocities directly to the physics variables
	    objTarget.phy_speed_x = velx;
        objTarget.phy_speed_y = vely;
		return true;
	} 
	else 
	{
	    // Stop completely when close enough to the target point
	    objTarget.phy_speed_x = 0;
        objTarget.phy_speed_y = 0;
		return false;
	}
}