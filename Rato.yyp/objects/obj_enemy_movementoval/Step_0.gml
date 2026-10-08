//Move enemy with the oval
if instance_exists(enemyId)
{
	enemyId.phy_position_x = phy_position_x;
	enemyId.phy_position_y = phy_position_y;
}
else
{
	instance_destroy();	
}