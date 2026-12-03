/// @description Point at and Move towards targetDoor

//Invisible if no json or not in active level
if (!global.loaded_json || global.leveltorestart == -4)
{
	room_struct = undefined
	visible = false
}
else
{
	//If loaded struct does not match current room
	if (global.leveltorestart != -4 && room != current_room || room_struct == undefined)
	{
		current_room = room
		room_struct = rd_get_room(room_get_name(room))
		
		show_debug_message(concat("Tried to load struct of room ", room_get_name(room), " for level ", room_get_name(global.leveltorestart)))
	}
	
	if (room_struct != undefined)
	{
		visible = true
		
		//use loaded struct to manipulate the arrow
	
		//Get target door for this time
		var _target_door = room_struct.target_door_NPT
	
		if (global.panic)
			_target_door = room_struct.target_door_PT
	
		//Make red if we're in a room during the wrong time
		var _red = false
		
		var _swap = _target_door == undefined || room_get_name(global.leveltorestart) == "tower_finalhallway"
	
		//target undefined means we
		//are in a oneway path during the wrong time
		//also swap if we are in CTOP because its a oneway level thats always in PT
		if (_swap)
		{
			_red = true
		
			//Flip target
			
			if (global.panic)
				_target_door = room_struct.target_door_NPT
			else
				_target_door = room_struct.target_door_PT
		}
	
		if (_red)
		{
			image_blend = c_red;
		}
		else
		{
			image_blend = c_white;
		}
	
		var _target_obj = obj_doorA
		
		switch _target_door
		{
			case "A":
				_target_obj = obj_doorA
				break
			case "B":
				_target_obj = obj_doorB
				break
			case "C":
				_target_obj = obj_doorC
				break
			case "D":
				_target_obj = obj_doorD
				break
			case "E":
				_target_obj = obj_doorE
				break
			case "F":
				_target_obj = obj_doorF
				break
			case "G":
				_target_obj = obj_doorG
				break
			case "taxi":
				_target_obj = obj_taxi
				break
			case "rocket":
				_target_obj = obj_spaceshuttle
				break
			case "secret":
				_target_obj = obj_secretportal
				break
		}
		
		if (instance_exists(obj_hungrypillar))
		{
			_target_obj = obj_hungrypillar
		}
	
		var _target = instance_find(_target_obj, 0);

		//if the target exists, point towards it
		//place between player and target, offset from player
		//but never further than target
		if (instance_exists(_target))
		{
		    var _player = obj_player;

		    // Margin from screen edges
		    var _margin = 32;

		    // Direction towards target
		    var _dir = point_direction(
		        _player.x, _player.y,
		        _target.x, _target.y
		    );

		    // Distance to target
		    var _target_distance = point_distance(
		        _player.x, _player.y,
		        _target.x, _target.y
		    );

		    // Screen boundaries with margin
		    var _left = camera_get_view_x(view_camera[0]) + _margin;
		    var _top = camera_get_view_y(view_camera[0]) + _margin;
		    var _right = camera_get_view_x(view_camera[0])
		        + camera_get_view_width(view_camera[0]) - _margin;
		    var _bottom = camera_get_view_y(view_camera[0])
		        + camera_get_view_height(view_camera[0]) - _margin;

		    // Direction vector
		    var _dx = lengthdir_x(1, _dir);
		    var _dy = lengthdir_y(1, _dir);

		    // Calculate distance to screen edge
		    var _screen_distance = _target_distance;

		    if (_dx > 0)
		        _screen_distance = min(_screen_distance, (_right - _player.x) / _dx);

		    if (_dx < 0)
		        _screen_distance = min(_screen_distance, (_left - _player.x) / _dx);

		    if (_dy > 0)
		        _screen_distance = min(_screen_distance, (_bottom - _player.y) / _dy);

		    if (_dy < 0)
		        _screen_distance = min(_screen_distance, (_top - _player.y) / _dy);

		    // Never go further than target
		    var _distance = min(_screen_distance, _target_distance);

		    // Position arrow
		    x = _player.x + lengthdir_x(_distance, _dir);
		    y = _player.y + lengthdir_y(_distance, _dir);

		    // Rotate arrow
		    image_angle = _dir - 90;
		}
	}
	
			
			
	
}