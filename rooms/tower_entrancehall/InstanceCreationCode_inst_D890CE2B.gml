targetRoom = tower_tutorial1

//Replace target with 1N if it was generated instead of tower_tutorial1
if (global.loaded_json)
{
	if variable_struct_exists(global.loaded_json_struct.levels, "tower_tutorial1N")
		targetRoom = tower_tutorial1N
}

//if (!obj_player1.ispeppino)
	//targetRoom = tower_tutorial1N
level = "tutorial"
sprite_index = spr_gate_tutorial
bgsprite = spr_gate_tutorialBG
title_index = 1
titlecard_index = 1
title_music = "event:/music/w1/medievaltitle"

//still load even in swap mode

//if global.swapmode
	//instance_destroy()
