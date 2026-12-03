function scr_room_goto(_room)
{	
	//Transition map is a map of maps
	//Key : Value is room_index : Map of letters
	
	//Letter Map
	//Key : Value is letter (string) : Destination Struct
	
	//Destination Struct
	//roomid : room index
	//letter : letter (string) TEST

	var current_targetDoor = obj_player.targetDoor;
	
	var current_room = room;

	if (global.panic && global.fill < 30 * 12)
	{
		global.fill = 30 * 12; //extend time for long levels
	}
	
	//Use map if we're currently in a level
	var _use_json_map = global.loaded_json && global.leveltorestart != -4 // && room_get_name(global.leveltorestart) != "undefined"
	
	if (_use_json_map
		&& !(_room == global.leveltorestart && obj_player.targetDoor == "A") //except if we are starting/restarting (target is level start and A)
		&& !(_room == boss_pizzaface && obj_player.targetDoor == "B")	//or B if pizzaface
	) 
	{
		show_debug_message("leveltorestart value: " + string(global.leveltorestart));
		show_debug_message("leveltorestart type: " + typeof(global.leveltorestart));
		show_debug_message("loaded_json: " + string(global.loaded_json));
		show_debug_message("room exists: " + string(room_exists(global.leveltorestart)));
		show_debug_message(concat("SCR room goto for room ", room_get_name(room), " of level ", room_get_name(global.leveltorestart)))
		
		//Get the door we just entered 
		var _door = rd_get_target_room_door()
		
		
		
		var _new_room_name = _door.target_room
		var _new_room_id = asset_get_index(_new_room_name)
		var _new_targetDoor = _door.target_letter
		
		//Store the door we're going to for later use (powerup)
		global.loaded_door = rd_get_room_door(_new_room_name, _new_targetDoor)
		
		var msg = concat("Move from ", room_get_name(current_room), " ", current_room, " ", current_targetDoor, " to ", _new_room_name, " ", _new_room_id, " ", _new_targetDoor);
		show_debug_message( msg );
		
		obj_player.targetDoor = _new_targetDoor;
		room_goto(_new_room_id)
		
		with (obj_randomizer) //trigger the enter room logic
		{
			var player_hsp = 0;
			var player_movespeed = 0;
				
			with (obj_player1)
			{
				player_hsp = hsp;
				player_movespeed = movespeed;
			}
				
			saved_hsp = player_hsp;
			saved_movespeed = player_movespeed;
				
			//Set on delay to allow transition objs to
			//Set their targetDoor in their step events
			alarm[0] = 2; //Delete/Solidfy unused transitions in the room
			alarm[1] = 2; //Reset powerup and add new one
		}
	}
	else
	{
		room_goto(_room);

		//clean up failed level entrances
		show_debug_message(concat("Went directly to room ", room_get_name(_room)))
		
		with (obj_randomizer)
			alarm[0] = 2;
	}
	
	
	
}
