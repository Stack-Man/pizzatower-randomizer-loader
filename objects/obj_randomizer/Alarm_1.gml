/// @description Clear and Give Transformation

//Clear transformation if applicable
rd_clear_transformation();

//Read door struct for powerup
if (global.loaded_door != undefined)
{
	if (variable_struct_exists(global.loaded_door, "powerup"))
	{
		var _powerup_struct = global.loaded_door.powerup
		
		var _powerup_time = _powerup_struct.poweruptime
		
		if (_powerup_time == "BOTH"
		|| (global.panic && _powerup_time == "PIZZATIME")
		|| (!global.panic && _powerup_time == "NOTPIZATIME") )
		{
			var _powerup_type = _powerup_struct.poweruptype
			rd_give_transformation(_powerup_type)
		}
		
		
	}
}
