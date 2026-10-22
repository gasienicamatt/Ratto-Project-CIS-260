/// @description Insert description here
// You can write your code in this editor
if (buildCol == true)
{
	//Create collission objects
	//IDK anymore, holy shit this works!!!
	var layId = layer_get_id("Tiles_Col");
	var tilemapId = layer_tilemap_get_id(layId);

	for (var r = 0; r < tilemap_get_width(tilemapId); r++)
	{
		for (var c = 0; c < tilemap_get_height(tilemapId); c++)
		{
			var tile = tilemap_get(tilemapId, r, c);
			var tileIndex = tile_get_index(tile);
			if (tileIndex !=0)
			{
				var rmX = tilemap_get_x(tilemapId) + (r * tilemap_get_tile_width(tilemapId));
	            var rmY = tilemap_get_y(tilemapId) + (c * tilemap_get_tile_height(tilemapId));
				instance_create_depth(rmX,rmY,-9999,obj_wall);
				show_debug_message("Collission x:"+string(rmX)+" y:"+string(rmY))
			}
		}
	}
	buildCol = false;
}