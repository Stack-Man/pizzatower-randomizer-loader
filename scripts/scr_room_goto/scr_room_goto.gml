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
	//and not restarting/entering a level
	if (global.loaded_json and rd_use_randomizer_logic_on_transition(_room))
	{
		show_debug_message("leveltorestart value: " + string(global.leveltorestart));
		show_debug_message("leveltorestart type: " + typeof(global.leveltorestart));
		show_debug_message("loaded_json: " + string(global.loaded_json));
		show_debug_message("room exists: " + string(room_exists(global.leveltorestart)));
		show_debug_message(concat("SCR room goto for room ", room_get_name(room), " of level ", room_get_name(global.leveltorestart)))
		
		//Get the door we just entered 
		var _door = rd_get_target_room_door()

		var _new_room_name = _door.target_room
		
		//Update room name for special cases where stored name does not match actual name
		_new_room_name = rd_handle_room_name(_new_room_name)
		
		var _new_room_id = asset_get_index(_new_room_name)
		var _new_targetDoor = _door.target_letter
		
		//Store the door we're going to for later use (powerup)
		global.loaded_door = rd_get_room_door(_new_room_name, _new_targetDoor)
		
		var msg = concat("Move from ", room_get_name(current_room), " ", current_room, " ", current_targetDoor, " to ", _new_room_name, " ", _new_room_id, " ", _new_targetDoor);
		show_debug_message( msg );
		
		//Store room name and door we exited from
		var _prev_room = room_get_name(room)
		var _prev_door = obj_player.targetDoor
		
		//Set target door and go to room
		//Player RoomStart handles transition with rd_transition()
		obj_player.targetDoor = _new_targetDoor;
		room_goto(_new_room_id)
		
		with (obj_randomizer)
		{
			prevroom = _prev_room
			prevdoor = _prev_door
				
			//Set on delay to allow transition objs to
			//Set their targetDoor in their step events
			//Delete/Solidfy unused transitions in the room
			alarm[0] = 2; 
		}
	}
	else
	{
		room_goto(_room);

		//clean up failed level entrances
		show_debug_message(concat("Went directly to room ", room_get_name(_room)))
		
		//Clean up failed level entrances
		//but only if we loaded a json, otherwise this will cause a crash!
		with (obj_randomizer)
		{
			prevroom = ""
			prevdoor = ""
			
			if (global.loaded_json)
				alarm[0] = 2;
		}
			
	}
	
	
	
}
