// You can write your code in this editor
if variable_global_exists("smallfont")
{
	draw_set_font(global.smallfont);
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	
	//Draw Version
	var versionstr = concat("RD V", version);
	
	
	if (global.loaded_json)
	{
		var seedstr = global.rando_seed;
	
		if (global.rando_seed < 0)
			seedstr = concat("M", seedstr);
			
		versionstr = concat(versionstr, " ", seedstr)
		
		versionstr = concat(versionstr, " ", prevroom, " ", prevdoor, " ", room_get_name(room), " ", obj_player.targetDoor)

	}
	
	
	
	draw_text(8, 0, versionstr);
	
	if (room == Mainmenu)
		draw_text(8, 24, "F1 TO LOAD JSON")
	
	//Draw failed load in top right
	//if selected JSON fails to load
	draw_set_font(-1);
	draw_set_halign(fa_right);
	draw_set_valign(fa_top);
	
	if (failed_load)
	{
		var _failed_string = concat("Failed to load ", failed_load_name)
		draw_text(24, 0, _failed_string)
	}
	
	draw_set_font(global.smallfont);
	
}