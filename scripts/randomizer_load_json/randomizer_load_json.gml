function rd_choose_json()
{
	// 1. Open the file dialog filtered to JSON files
	var _file_path = get_open_filename("JSON files|*.json", "");
	return _file_path
}

function rd_load_json(_filename) {
    // 1. Check if the file exists first to prevent errors
    if (!file_exists(_filename)) {
        return undefined;
    }

    // 2. Load the file into a buffer and read the text
    var _buffer = buffer_load(_filename);
    var _json_string = buffer_read(_buffer, buffer_text);
    
    // 3. Delete the buffer immediately to prevent memory leaks
    buffer_delete(_buffer);

    // 4. Parse the JSON string into a GML struct or array
	global.loaded_json = true
    return json_parse(_json_string);
}

function rd_get_current_doors()
{
    var _room =  rd_get_room(room_get_name(room));

    return _room.doors;
}

function rd_get_room(_room_name)
{
	var _level_name = room_get_name(global.leveltorestart);
	var _level = global.loaded_json_struct.levels[$ _level_name];
    var _room = _level.rooms[$ _room_name];
	
	return _room
}

function rd_get_target_room_door()
{
	var _door_letter = obj_player.targetDoor
		
	var _doors = rd_get_current_doors()
	
	return _doors[$ _door_letter]
}

function rd_get_room_door(_room_name, _door_letter)
{
    var _room = rd_get_room(_room_name)

    var _doors = _room.doors;
	
	return _doors[$ _door_letter]
}