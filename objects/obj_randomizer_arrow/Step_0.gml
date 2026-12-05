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
	
		var _swap = _target_door == undefined || room_get_name(global.leveltorestart) == "tower_finalhallway"
	
		//target undefined means we
		//are in a oneway path during the wrong time
		//also swap if we are in CTOP because its a oneway level thats always in PT
		if (_swap)
		{
			if (global.panic)
				_target_door = room_struct.target_door_NPT
			else
				_target_door = room_struct.target_door_PT
		}
	
	
		var _target = undefined
		
		if (instance_exists(obj_hungrypillar))
		{
			var _target_obj = obj_hungrypillar
			_target = instance_find(_target_obj, 0);
		}
		else
		{
			//Only find the target transition obj if room or target door or current level
			//no longer match what it was when we loaded the target
			if (room != loaded_room || _target_door != loaded_door || loaded_level != global.leveltorestart)
			{
				//target the transition object instead of the door object
				var _results = rd_get_transition_obj_of_target_door(_target_door)

				var _door_type = _results[0]
				var _door_obj = _results[1]
				var _target_transition_type = _results[2]
				var _target_transition_obj = _results[3]
			
				if (_target_transition_obj != undefined)
				{
					loaded_room = room
					loaded_door = _target_door
					loaded_target = _target_transition_obj
					loaded_level = global.leveltorestart
				
					show_debug_message(concat("arrow loaded ", loaded_door, " with object type ", object_get_name(loaded_target)))
			
					_target = loaded_target
				}
				else
				{
					show_debug_message(concat("Arrow could not load ", _target_door))
				}
				
			}
			//use the already loaded target
			else
			{
				_target = loaded_target
			}
			
		}
		
		//Place and rotate the arrow relative to target
		//Keep outside target's sprite bounds
		//Keep on screen
		//And make invisible when player is close
		//TODO: doesn't position arrow properly for keydoor and taxi, or exit gate, or john
		if (instance_exists(_target))
		{
			var _player = obj_player
			var _margin = 32
			
			//get sprite bbox x/y world coordinates
			var _sprite = _target.sprite_index
			var _sprite_left = _target.x + sprite_get_bbox_left(_sprite) - _margin;
			var _sprite_right = _target.x + sprite_get_bbox_right(_sprite) + _margin;
			var _sprite_top = _target.y + sprite_get_bbox_top(_sprite) - _margin;
			var _sprite_bottom = _target.y + sprite_get_bbox_bottom(_sprite) + _margin;
			
			//get screen x/y world coordinates
			var _cam = view_camera[0];
			var _screen_left = camera_get_view_x(_cam) + _margin;
			var _screen_right = camera_get_view_x(_cam) + camera_get_view_width(_cam) - _margin;
			var _screen_top = camera_get_view_y(_cam) + _margin;
			var _screen_bottom = camera_get_view_y(_cam) + camera_get_view_height(_cam) - _margin;
			
			//_screen_right > _sprite_left == sprite's left side is on screen
			var _left = min(_sprite_left, _screen_right)
			var _right = max(_sprite_right, _screen_left)
			var _top = min(_sprite_top, _screen_bottom)
			var _bottom = max(_sprite_bottom, _screen_top)
			
			//Keep aligned with player for whichever value doesn't clamp (player is between both sides)
			var _arrow_x = _player.x
			var _arrow_y = _player.y
			
			//player entirely left of left side, use that side as x
			if (_player.x < _left)
				_arrow_x = _left
			else if (_player.x > _right)
				_arrow_x = _right
			
			if (_player.y < _top)
				_arrow_y = _top
			else if (_player.y > _bottom)
				_arrow_y = _bottom
			
			
			//If player is close to arrow or its within the sprite bounds, the arrow will turn invisible
			var final_distance = point_distance(_player.x, _player.y, _arrow_x, _arrow_y)
			visible = final_distance > 32
			
			//Place arrow
			x = _arrow_x
			y = _arrow_y
			
			//Rotate arrow
			//point towards target center
			var _center_x = _target.x - sprite_get_xoffset(_target.sprite_index) + (_target.sprite_width * 0.5);
			var _center_y = _target.y - sprite_get_yoffset(_target.sprite_index) + (_target.sprite_height * 0.5)
			var _angle = point_direction(_arrow_x, _arrow_y, _center_x, _center_y);
		    image_angle = _angle - 90;
		}
		
	}		
	
}