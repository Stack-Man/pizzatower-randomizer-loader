function rd_clear_transformation()
{
	if (instance_exists(obj_wartimer))
	{
		with(obj_wartimer)
		{
			instance_destroy(self);
		}
	}

	if (instance_exists(obj_trapghost))
	{
		with (obj_trapghost)
		{
			instance_destroy(self);
		}
	}

	if (current_powerup == poweruptype.satan)
	{
		global.noisejetpack = false;
	}
	
	//Clear any powerups leftover (mort barrel rocket?)
	with (obj_player)
	{
		//TODO: will this prevent clearing transformations upon exiting a door? This function gets called 2 frames after entering the room so maybe not
		if (!scr_transformationcheck() && state != states.comingoutdoor && state != states.door)
		{
			if state == states.ghost
				notification_push(notifs.priest_ghost, [ghosttimer, room]);
			if (state == states.mort || state == states.mortjump || state == states.morthook || state == states.mortattack || state == states.mortjump || state == states.boxxedpep || state == states.boxxedpepjump || state == states.boxxedpepspin || state == states.ghost || state == states.barrelslide || state == states.barrel || state == states.barreljump)
			{
				if hsp != 0
					xscale = sign(hsp);
				movespeed = abs(hsp);
			}

			transformationsnd = false;
			state = states.normal;
			sprite_index = spr_idle;
			dir = xscale;
			ghostdash = false;
			ghostpepper = 0;
		}
	}
	
	//Clear natural and given shotgun
	with (obj_player)
	{
		if shotgunAnim
		{
			shotgunAnim = false;

			if state == states.shotgunshoot
				state = states.normal;
		}
	
	}
	
	if (current_powerup == poweruptype.gustavo)
	{
		rd_peppino();
	}
	
	if (instance_exists(obj_player1) && obj_player1.isgustavo) //clear natural gustavo from street jail or forest G1
	{
		rd_peppino();
	}
	
	current_powerup = poweruptype.none;
}


//TODO: implement "ghostking ball" for that gerome door loop room in chateau
function rd_give_transformation(upper_name)
{
	var name = string_lower(upper_name)
	
	show_debug_message( concat("Giving Powerup: ", name) );
	
	with (obj_player)
	{
		switch (name)
		{
			case "barrel":
				rd_barrel();
				break;
			case "satan":
				rd_satan();
				break;
			case "shotgun":
				rd_shotgun();
				break;
			case "gustavo":
				rd_gustavo();
				break;
			case "ghostking":
				rd_ghostking();
				break;
			case "ghostking_ball":
				rd_ghostking();
				rd_ball();
				break;
			case "rocket":
				rd_rocket();
				break;
			default:
				break;
		}
	}
	
	//Track given powerup to help transformation cleanup later
	switch (name)
	{
		case "barrel":
			current_powerup = poweruptype.barrel;
			break;
		case "satan":
			current_powerup = poweruptype.satan;
			break;
		case "shotgun":
			current_powerup = poweruptype.shotgun;
			break;
		case "gustavo":
			current_powerup = poweruptype.gustavo;
			break;
		case "ghostking_ball":
		case "ghostking":
			current_powerup = poweruptype.ghostking;
		default:
			break;
	}
	
}

function rd_rocket()
{
	with (obj_player)
	{
		state = states.rocket;
		sprite_index = spr_rocketstart;
		image_index = 0;
		if movespeed < 8
			movespeed = 8;
	}
}

function rd_ghostking()
{
	if (!instance_exists(obj_trapghost) )
	{
		with(obj_player)
		{
			instance_create_depth(x, y, depth, obj_trapghost);
		}
	}
}

function rd_ball()
{
	with (obj_player)
	{
		state = states.tumble
		
		movespeed = 10;
		vsp = 0;
		sprite_index = spr_tumble;
	}
}

function rd_barrel()
{
	movespeed = hsp;
	state = states.barrel;
	image_index = 0;
}

function rd_satan()
{
	global.noisejetpack = true;
}

function rd_shotgun()
{
	shotgunAnim = true;
}

function rd_peppino()
{
	with obj_player1
	{
		if isgustavo
		{
			isgustavo = false;
			brick = false;

			sprite_index = spr_player_idle;
			
			var in_mach_speed = gustavodash == 51;
			gustavodash = 0;
			
			switch (state)
			{
				case states.comingoutdoor:
					state = states.comingoutdoor;
					break;
				case 191: //rat idle
					if (in_mach_speed)
					{
						state = 121;
						sprite_index = spr_player_mach4;
					}
					else
						state = 104;
					break;
				case 192: //rat jump
					if (in_mach_speed)
					{
						state = 121;
						sprite_index = spr_player_mach4;
					}
					else
						state = 92;
					break;
				case 259: //gustavo spin
					state = 42;
					break;
				//case 204: //skid
					//state = 105;
					//break;
				case 197: //stomp
					state = 108;
					break;
				default:
					state = states.normal;
					break;
			}
			
			if (movespeed < 0) //flip to positive if it was negative (its can be negative as gus)
				movespeed = movespeed * -1;
		}
		
	}
	
	with obj_swapmodefollow
	{
		isgustavo = false;
		get_character_spr();
	}
}

function rd_gustavo()
{
	with obj_player1
	{
		if ispeppino
		{
			//gustavodash = 0;
			isgustavo = true;
			
			sprite_index = spr_player_ratmountidle;

			brick = true;
			
			switch (state)
			{	
				case 5: //grabslide
					state = states.ratmount;
					//gustavodash = 51;
					sprite_index = spr_player_ratmountmach3;
					
					break;
				
				case 121: //run
					state = states.ratmount;
					//gustavodash = 51;
					sprite_index = spr_player_ratmountmach3;
					
					break;
				case 108: //groundpound
					state = 197;
					break;
				case states.comingoutdoor:
					state = states.comingoutdoor;
					break;
				default:
					state = states.ratmount;
					break;
			}
			
			if (hsp < 0) //make negative for gus, since its only positive as peppino
				movespeed = hsp;
			
			ratmount_movespeed = min(12, abs(movespeed) );
			
			if (abs(movespeed) >= 12)
				gustavodash = 51;
			
			if (movespeed > 12)
				movespeed = 12;
			
			if (movespeed < -12)
				movespeed = -12;
			
			if (hsp > 12)
				hsp = 12;
			
			if (hsp < -12)
				hsp = -12;
		}
	}
	
	with obj_swapmodefollow
	{
		isgustavo = true;
		get_character_spr();
	}
}