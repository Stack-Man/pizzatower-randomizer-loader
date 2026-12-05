/// @description Check levels beat on curernt floor
//  Used to set global.beat_all_levels for the current floor
//  Used by obj_stick step to allow opening the boss door of the current floor

//Only check for levels beat if a json is loaded
if (global.loaded_json)
	rd_check_levels_beat();