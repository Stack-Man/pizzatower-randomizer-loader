//in obj_player room_start, send to a obj_doorX object based on current targetDoor
//This overrides the original placement logic which determins where to place the player
//In the room, relative to the letter object
//Keep this function because we use it for non-random transitions
function rd_send_to_door(_door_obj)
{
	if (instance_exists(_door_obj))
	{
		if hallway == 1
		{
			var _hallway = instance_place(_door_obj.x, _door_obj.y, obj_hallway)
			
			if (_hallway != noone)
			{
				rd_hallway(_hallway, _door_obj)
			}
			
			
		}	
		else if box == 1
		{
			x = _door_obj.x + 32;
			y = _door_obj.y - 14;
		}
		else
		{
			x = _door_obj.x + 16;
			y = _door_obj.y - 14;
		}
	}
}

function rd_use_randomizer_logic_on_transition(_room)
{
	show_debug_message(concat("Checking if we should use rd logic on ", room_get_name(_room), " in level ", room_get_name(global.leveltorestart) + " at door " + obj_player.targetDoor ) )
	
	var _use_randomize_transition_logic = 
		global.leveltorestart != -4 //in a level
		and not (_room == global.leveltorestart and obj_player.targetDoor == "A") //not entering from the first room's leevel door
		and not (_room == boss_pizzaface and obj_player.targetDoor == "B") //or B if pizzaface
		
	show_debug_message(concat("Should we? ", _use_randomize_transition_logic))
		
	return _use_randomize_transition_logic
}

//we MUST run this function in an alarm with a delay
//because door objects do NOT set their targetDoor until their step function!

//TODO: (cosmetic), does not arrive in taxi/shuttle if taxistop/spaceshuttlestop was destination
function rd_transition()
{
	//Assume we are called by obj_player
	
	show_debug_message(concat("Using RD transition in ", room_get_name(room), " for ", targetDoor))
	
	var _target_door = targetDoor
	
	
	//Exiting from taxi and not entering taxi, override some values
	if (state = states.taxi and !(_target_door == "taxi" or _target_door == "taxistart"))
	{
		cutscene = false
		visible = true
	}

	var _results = rd_get_transition_obj_of_target_door(_target_door)

	var _door_type = _results[0]
	var _door_obj = _results[1]
	var _target_transition_type = _results[2]
	var _target_transition_obj = _results[3]
		
	//assume type is defined if obj is
	if (_target_transition_obj != undefined) 
	{
		show_debug_message(concat("Found transition for ", _target_door, " of type ", object_get_name(_target_transition_type)))
		
		//Perform player placement logic
		switch (_target_transition_type)
		{
			case obj_hallway:
				rd_hallway(_target_transition_obj, _door_obj)
				break;
			case obj_verticalhallway:
				rd_verticalhallway(_target_transition_obj, _door_obj)
				break;
			case obj_door:
			case obj_geromedoor:
			case obj_keydoor:
				rd_door(_target_transition_obj, _door_obj)
				break;
			case obj_boxofpizza:
				rd_box(_target_transition_obj, _door_obj)
				break;
			case obj_spaceshuttlestop:
				rd_spaceshuttle(_target_transition_obj, _door_obj)
				break;
			case obj_stopsign:
			case obj_taxi:
				rd_taxi(_target_transition_obj, _door_obj)
				break;
			case obj_secretportal:
				rd_secretportal(_target_transition_obj, _door_obj)
				break;
			case obj_secretportalstart:
				rd_secretportalstart(_target_transition_obj, _door_obj)
				break;
		}
	}
	else
	{
		show_debug_message(concat("Could not find transition with target door ", targetDoor))
	}

}

function rd_get_transition_obj_of_target_door(_target_door)
{
	var _door_type = obj_doorA
	
	//Get the type of door object we want to target
	switch (_target_door)
	{
		case "A":
			_door_type = obj_doorA;
			break;
		case "B":
			_door_type = obj_doorB;
			break;
		case "C":
			_door_type = obj_doorC;
			break;
		case "D":
			_door_type = obj_doorD;
			break;
		case "E":
			_door_type = obj_doorE;
			break;
		case "F":
			_door_type = obj_doorF;
			break;
		case "G":
			_door_type = obj_doorG;
			break;
		case "ROCKET":
		case "rocket":
			_door_type = obj_spaceshuttlestop
			break;
		//differentiate between taxi destination and taxistart destinationn
		//taxisart is stopsign, taxi is actual taxi
		//this is needed for street_houseX rooms in case the player goes backwards after exiting
		case "taxi":
			_door_type = obj_taxi
			break;
		case "taxistart":
			_door_type = obj_stopsign
			break;
		case "secret":
			_door_type = obj_secretportal
		default:
			show_debug_message(concat("rd_get_transition_obj_of_target_door not implemented for targetDoor ", _target_door))
			break;
	}
	
	show_debug_message(concat("rd_get_transition_obj_of_target_door for ", _target_door, " is obj ", object_get_name(_door_type)))
		
	//Get the first instance of this door object
	//Assume it exists
	var _door_obj = instance_find(_door_type, 0);
		
	var _possible_transitions = [obj_door, obj_keydoor, obj_geromedoor, obj_boxofpizza, obj_hallway, obj_verticalhallway]
	var _target_transition_obj = undefined
	var _target_transition_type = undefined
	
	//If door obj doesn't exist, it may be war_13, which has A defined for its exit even though it doesnt exist
	if (_door_obj == noone)
	{
		var _possible_exit_gate = instance_find(obj_exitgate, 0);
		
		if (_possible_exit_gate != noone)
		{
			_target_transition_obj = _possible_exit_gate
			_target_transition_type = obj_exitgate
		}
	}
		
	//Skip search for these, there is only one
	//instance and it has no "targetDoor" variable
	else if (array_contains(["taxi", "rocket", "ROCKET", "taxistart"], _target_door))
	{
		_target_transition_obj = instance_find(_door_type, 0);
		_target_transition_type = _door_type
		_door_obj = _target_transition_obj
				
	}
	//decide if we are connecting to a secret start
	//or exit
	else if (_target_door == "secret")
	{
		//prioritize obj_secretportalstart if it exists (inside secret room)
		_target_transition_obj = instance_find(obj_secretportalstart, 0);
			
		if (_target_transition_obj != noone)
		{
			_target_transition_type = obj_secretportalstart
		}
			
		//otherwise, use obj_secretportal (exiting secret room)
		else
		{
			_target_transition_obj = instance_find(obj_secretportal, 0);
			_target_transition_type = obj_secretportal
		}
			
		_door_obj = _target_transition_obj
			
	}
	//otherwise, find the obj with the correct targetDoor
	else
	{
		
		//Check if door obj is overlapping with an exit gate before checking targetDoors
		var _possible_exit_gate = instance_position(_door_obj.x, _door_obj.y, obj_exitgate)
		
		if (_possible_exit_gate != noone)
		{
			_target_transition_obj = _possible_exit_gate
			_target_transition_type = obj_exitgate
		}
		else
		{
			//Find the first transition object with the correct targetDoor
			for (var i = 0; i < array_length(_possible_transitions); i++)
			{
				var _candidate_transition = _possible_transitions[i]
				var _found = false
			
				//with every transition of this type
				with (_candidate_transition)
				{
					if (_candidate_transition == obj_door)
					{
						//For obj_door only, the targetDoor init is in alarm
						event_perform(ev_alarm, 0)
					}
					else
					{
						//Force the object to run step code,
						//which initializes its targetDoor variable
						event_perform(ev_step, ev_step_normal) 
					}
					
					//if targetDoor of tested obj is a match, break and use this transition
					if (targetDoor == _target_door)
					{
						show_debug_message(concat("Found Target ", object_get_name(_candidate_transition), " had ", targetDoor, " which IS ", _target_door))
					
						_found = true
						_target_transition_obj = self
						_target_transition_type = _candidate_transition
						break;
					}
					else
					{
						show_debug_message(concat("Target ", object_get_name(_candidate_transition), " had ", targetDoor, " which is not ", _target_door))
					}
				}
				
				if (_found)
					break;
					
			}
		}
		
		
	}
	
	return [_door_type, _door_obj, _target_transition_type, _target_transition_obj]
}

//Functions below assume we are acting on an obj_player

function rd_hallway(_hallway, _door_obj)
{
	//Update VSP and HSP and state
	//if not entering from another hallway
	if (not hallway)
	{
		state = states.normal
		
		hsp = abs(vsp) * _hallway.image_xscale * -1;	
		vsp = 0
	}
	
	var _true_direction =  _hallway.image_xscale * -1;	
	//Place player relative to the DESTINATION hallway's 
	//direciton and scale, instead of the SOURCE hallway
	x = _door_obj.x + (_true_direction * 100);
	y = _door_obj.y - 14;
}

//TODO: Doesn't work if shotgun is applied
function rd_superjump()
{
	//TODO: no sound plays
	var sjumpsnd = superjumpsnd;
	if !ispeppino
		sjumpsnd = snd_noiseSjump;
		
	fmod_event_instance_set_parameter(sjumpsnd, "state", 2, true);
	
	sprite_index = spr_superjump;
	state = states.Sjump;
	vsp = min(vsp, -17);
	image_index = 0;
}

//TODO: does not work at all
function rd_bodyslam()
{
	state = states.freefall;
	freefallsmash = 12;
	vsp = max(vsp, 14);
	sprite_index = spr_bodyslamfall;
	image_index = 0;
}

function rd_verticalhallway(_verticalhallway, _door_obj)
{
	verticalbuffer = 2;
	
	//Update some values and state
	//if we are not entering from another vhallway
	if (not verticalhallway)
	{
		//vertical x is stored as a percentage of how far along
		//the player is on the ENTERING vhallway
		//If we are not entering from a vhallway, then set to 0.5 (center)
		vertical_x = 0.5
		
		//Expects vhallway to be sign of ENTERING vhallway, which is
		//flip of target vhallway
		vhallwaydirection = sign(_verticalhallway.image_yscale) * -1 
		
		//Update state since we may be in an incompatible state
		
		//clear HSP
		hsp = 0

		//TODO: does not work if shotgun powerup is given,
		//may be overriding?
		if (vhallwaydirection > 0)
		{
			rd_bodyslam()
		}
		else
		{
			rd_superjump()
		}
		
	}
	
	//Determine where to place player
	//using vertical_x (percentage) and vhallway width
	x = _verticalhallway.x + (_verticalhallway.sprite_width * vertical_x);
	
	//Use player's bounding box to clamp x between 
	//player bbox offset from vhall's x pos
	//and bbox offset from vhall's right bbox
	//dunno why...
	var bbox_size = abs(bbox_right - bbox_left);
	x = clamp(x, _verticalhallway.x + bbox_size, _verticalhallway.bbox_right - bbox_size);
	
	//Not sure what this does, not a native GML function 
	//nor defined in this codebase
	trace(x, _verticalhallway.x);
	
	//Offset Y based on vhall direction
	if vhallwaydirection > 0
		y = _verticalhallway.bbox_bottom + 32;
	else
		y = _verticalhallway.bbox_top - 78;
		
	if verticalstate == states.climbwall
		state = states.climbwall;
	
	//Place player along the wall
	//Use their xscale to find the wall we want to be placed along
	if state == states.climbwall
	{
		x = round(x);
		var i = 0;
		while (!scr_solid(x + xscale, y))
		{
			x += xscale;
			trace(x);
			i++;
			if i > room_width
				break;
		}
	}
	
	y += verticalhall_vsp;
	vsp = verticalhall_vsp;

	y += (vhallwaydirection * 20);
	y = floor(y);
	
	verticalstate = states.normal;
}

function rd_door(_door, _door_obj)
{
	vsp = 0
	hsp = 0
	
	state = states.comingoutdoor
	image_index = 0;
	
	x = _door_obj.x + 16;
	y = _door_obj.y - 14;
}

function rd_box(_box, _door_obj)
{
	vsp = 0
	hsp = 0
	
	state = states.normal
	image_index = 0;
	
	x = _door_obj.x + 32;
	y = _door_obj.y - 14;
}

function rd_taxi(_stopsign, _door_obj)
{
	x = _stopsign.x;
	y = _stopsign.y;
}

function rd_spaceshuttle(_spaceshuttlestop, _door_obj)
{
	x = _spaceshuttlestop.x;
	y = _spaceshuttlestop.y;
}

function rd_secretportal(_secretportal, _door_obj)
{
	x = _secretportal.x;
	y = _secretportal.y;
}

function rd_secretportalstart(_secretportalstart, _door_obj)
{
	x = _secretportalstart.x;
	y = _secretportalstart.y;
}

