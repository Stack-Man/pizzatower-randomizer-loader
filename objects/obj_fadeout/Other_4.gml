if room == Titlescreen && obj_player.state == states.titlescreen
{
	obj_player1.sprite_index = spr_player_machfreefall;
	obj_player1.state = states.backbreaker;
	obj_player1.movespeed = 6;
	obj_player1.vsp = 5;
	obj_player1.xscale = 1;
	obj_player1.player_x = 50;
	obj_player1.player_y = 50;
}
if obj_player.state == states.taxi and obj_player.targetDoor == "taxi"
{
	if !global.pizzadelivery
	{
		if (instance_exists(obj_stopsign))
		{
			with (instance_create(obj_stopsign.x - (SCREEN_WIDTH / 2), obj_stopsign.y, obj_taxidud))
			{
				playerid = obj_player1;
				if obj_player1.policetaxi
				{
					obj_player1.policetaxi = false;
					sprite_index = spr_taxicop;
				}
			}
		}
		
		if obj_player1.policetaxi
		{
			obj_player1.policetaxi = false;
		}
	}
		
	else
	{
		if (instance_exists(obj_checkpoint))
		{
			with (instance_create(obj_checkpoint.x - (SCREEN_WIDTH / 2), obj_checkpoint.y - 50, obj_taxidud))
				playerid = obj_player1;
			
			with obj_player
			{
				x = obj_checkpoint.x;
				y = obj_checkpoint.y - 50;
			}
		}
		
	}
}
if obj_player.state == states.policetaxi
{
	with obj_player
	{
		visible = true;
		state = states.normal;
	}
}
if obj_player.state == states.spaceshuttle and instance_exists(obj_spaceshuttlestop) and obj_player.targetDoor == "rocket"
	instance_create(obj_spaceshuttlestop.x, camera_get_view_y(view_camera[0]) - 50, obj_spaceshuttletrans);
