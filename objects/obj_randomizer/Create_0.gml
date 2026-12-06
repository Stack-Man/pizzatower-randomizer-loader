//Keep UI text in front
depth = -6000;

version = "1.3";

//Progression
//Track level
global.levels_beat = 0;
global.beat_all_levels = false;
global.total_levels = 4;

//Loading
global.loaded_json = false
global.loaded_json_struct = undefined
global.loaded_door = undefined
failed_load = false
failed_load_name = "NONE"

global.boss_levels = [boss_pepperman, boss_vigilante, boss_noise, boss_fakepep, boss_pizzaface]

saved_hsp = 0;
saved_movespeed = 0;
current_powerup = poweruptype.none;

prevroom = ""
prevdoor = ""
