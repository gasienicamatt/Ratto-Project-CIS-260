//Move enemy with the oval
// Place this in the END STEP EVENT of the glued object
if instance_exists(enemyId)
{
	enemyId.phy_position_x = phy_position_x+enemyId.ovalOffX;
	enemyId.phy_position_y = phy_position_y+enemyId.ovalOffY;
	
	//hide collissions
	if (enemyId.collide == false)
	{
		phy_active = false;
	}
	else
	{
		phy_active = true;
	}
}
else
{
	instance_destroy();	
}
	
	

