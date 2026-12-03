//Create or delete key/gerome if it is needed for the current room
function rd_key(create)
{
	if (create)
	{
		global.key_inv = true;
	
		with (obj_player1)
			instance_create(x, y, obj_keyfollow);
	}
	else
	{
		global.key_inv = false;
		
		with (obj_keyfollow)
			instance_destroy(self);
	}
}

function rd_gerome(create)
{
	if (create)
	{
		global.gerome = true;
	
		with (obj_player1)
			instance_create(x, y, obj_geromefollow);
	}
	else
	{
		global.gerome = false;
		
		with (obj_geromefollow)
			instance_destroy(self);
	}
}



