/// @description Remove Unused Transitions
//upon entering the room, remove unused transitions and put obj_solid in place of hallways

//Delete crashing door after 2 frames
//TODO: For some reason must do it a second time despite
//Alreading deleting obj_door below
show_debug_message(concat("Performing cleanup of unused transitions while in room ", room_get_name(room), " and leveltorestart ", room_get_name(global.leveltorestart)
))
alarm[2] = 2;

//Delete lapportals
with (obj_lapportal)
{
	instance_destroy(self);
}

//Delete doors that don't have a targetRoom
//TODO: Why are we effectively deleting doors three times?
//Once here, again below, and again in alarm[2]?
with (obj_door)
{
	if (!variable_instance_exists(self, "targetRoom"))
		instance_destroy(self);
}

//Delete/Solidify transitions that don't have a target
if (global.leveltorestart != -4)
{
	var _msg = concat("Clearing transitions in level ", room_get_name(global.leveltorestart))
	show_debug_message(_msg)
	
	var _doors = rd_get_current_doors()
	
	//Delete doors
	with (obj_door)
	{
		if (!variable_struct_exists(_doors, targetDoor))
		{
			show_debug_message(concat("Destroying obj_door at ", targetDoor))
			instance_destroy(self);
		}
		else
		{
			show_debug_message(concat("Not Destroying obj_door at ", targetDoor))
		}
			
	}

	//Replace boxes with a solid version
	with (obj_boxofpizza)
	{
		if (!variable_struct_exists(_doors, targetDoor))
		{
			var xscale = image_xscale;
			var yscale = image_yscale;
			var orginal_depth = depth;
			var orginal_layer = layer;
			
			with (instance_create_depth(x, y, depth, obj_closedboxofpizza))
			{
				image_xscale = xscale;
				image_yscale = yscale;
				depth = orginal_depth;
				layer = orginal_layer;
			}
			
			instance_destroy(self);
		}	
	}

	//Delete gerome doors
	with (obj_geromedoor)
	{
		if (!variable_struct_exists(_doors, targetDoor))
			instance_destroy(self);
	}
	
	//Delete taxis
	with (obj_taxi)
	{
		if (!variable_struct_exists(_doors, "taxi"))
			instance_destroy(self);
	}
	
	//Delete secrets
	with (obj_secretportal)
	{
		if (!variable_struct_exists(_doors, "secret"))
			instance_destroy(self);
	}

	//Delete key doors
	with (obj_keydoor)
	{
		if (!variable_struct_exists(_doors, targetDoor))
		{
			show_debug_message(concat("Destroying obj_keydoor at ", targetDoor))
			instance_destroy(self);
		}
		else
		{
			show_debug_message(concat("Not Destroying obj_keydoor at ", targetDoor))
		}
	}

	//replace hallways with solid versions
	with (obj_hallway)
	{
		if (!variable_struct_exists(_doors, targetDoor))
		{
			var xscale = image_xscale;
			var yscale = image_yscale;
			var orginal_depth = depth;
			var orginal_layer = layer;
			
			with (instance_create_depth(x, y, depth, obj_hallway_blocked))
			{
				image_xscale = xscale;
				image_yscale = yscale;
				depth = orginal_depth;
				layer = orginal_layer;
			}
			
			instance_destroy(self);
		}	
	}

	//replace vertical hallways with solid versions
	with (obj_verticalhallway)
	{
		if (!variable_struct_exists(_doors, targetDoor))
		{
			var xscale = image_xscale;
			var yscale = image_yscale;
			var orginal_depth = depth;
			var orginal_layer = layer;
			
			with (instance_create_depth(x, y, depth, obj_verticalhallway_blocked))
			{
				image_xscale = xscale;
				image_yscale = yscale;
				depth = orginal_depth;
				layer = orginal_layer;
			}
			
			instance_destroy(self);
		}	
	}
}