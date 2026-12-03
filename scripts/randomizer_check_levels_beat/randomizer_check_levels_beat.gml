//Check which levels on this floor have been beaten, to allow
//obj_stick to be purchased and open the boss
function rd_check_levels_beat()
{
	ini_open_from_string(obj_savesystem.ini_str);
	
	global.total_levels = 4;
	
	if (room == tower_1 || room == tower_johngutterhall || room == tower_entrancehall)
	{
		global.total_levels = rd_check_levels_exist([entrance_1, ruin_1, dungeon_1, medieval_1]);
		global.levels_beat = rd_check_levels(["entrance", "ruin", "dungeon", "medieval"]);
		
	}
	else if (room == tower_2)
	{
		global.total_levels = rd_check_levels_exist([saloon_1, farm_2, badland_1, graveyard_1]);
		global.levels_beat = rd_check_levels(["saloon", "farm", "badland", "graveyard"]);
	}
	else if (room == tower_3)
	{
		global.total_levels = rd_check_levels_exist([space_1, minigolf_1, plage_entrance, medieval_1]);
		global.levels_beat = rd_check_levels(["space", "minigolf", "plage", "forest"]);
	}
	else if (room == tower_4)
	{
		global.total_levels = rd_check_levels_exist([freezer_1, industrial_1, sewer_1, street_intro]);
		global.levels_beat = rd_check_levels(["freezer", "industrial", "sewer", "street"]);
	}
	else if (room == tower_5 || room == tower_pizzafacehall || room == tower_outside)
	{
		global.total_levels = rd_check_levels_exist([war_1, kidsparty_1, chateau_1]);
		global.levels_beat = rd_check_levels(["war", "kidsparty", "chateau"]);
	}	
	
	global.beat_all_levels = global.levels_beat >= global.total_levels;
	
	ini_close();
}

function rd_check_levels_exist(_levels)
{
	var total = 0;
	
	for (var l = 0; l < array_length(_levels); l++)
	{
		var _level_name = _levels[l];
		
		if (variable_struct_exists(global.loaded_json_struct.levels, _level_name))
			total++;
	}
	
	return total;
	
}

function rd_check_levels(level_names)
{
	var beat_all = true;
	var beat_total = 0;
	
	for (var l = 0; l < array_length(level_names); l++)
	{
		var highscore = ini_read_real("Highscore", level_names[l], -1);
		
		if (highscore == -1)
			beat_all = false;
		else
			beat_total++;
		
	}
	
	//global.beat_all_levels = beat_all;
	return beat_total;
}