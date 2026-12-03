ini_open_from_string(obj_savesystem.ini_str);
var _destroyed = ini_read_real("Tutorial", "finished", false);
ini_close();

//Don't auto destroy in swap mode
//if global.swapmode
	//_destroyed = true;

//Destroy if tutorial doesn't exist
if (global.loaded_json 
	&& !variable_struct_exists(global.loaded_json_struct.levels, "tower_tutorial1")
	&& !variable_struct_exists(global.loaded_json_struct.levels, "tower_tutorial1N")
	)
	_destroyed = true

if _destroyed
{
	ini_open_from_string(obj_savesystem.ini_str);
	if global.swapmode
	{
		ini_write_real("Tutorial", "finished", true);
		ini_write_real("Tutorial", "lapunlocked", true);
	}
	
	_destroyed = ini_read_real("Tutorial", "tutorialcutscene", false);
	if !_destroyed
	{
		ini_write_real("Tutorial", "tutorialcutscene", true);
		with obj_tutorialblock
		{
			with obj_player
			{
				if place_meeting(x, y, obj_startgate)
					other.alarm[0] = 100;
			}
		}
	}
	if alarm[0] == -1
		instance_destroy();
	obj_savesystem.ini_str = ini_close();
}
