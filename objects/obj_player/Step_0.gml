
var did_jump = false;

// INPUTS
if dying == false {
rightKey       = keyboard_check(ord("D")) or keyboard_check(vk_right);
leftKey        = keyboard_check( ord("A")) or keyboard_check(vk_left);
jumpKeyPressed = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_up) or keyboard_check_pressed(vk_space);
downkey        = keyboard_check(ord("S")) or keyboard_check(vk_down);
restart        = keyboard_check_pressed(ord("R"));
escape_key	   = keyboard_check_pressed(vk_escape);
}


if (escape_key) {
	room_goto(RoomHub)
}

//reset the game
if (restart) {
room_restart();
}

// SPEEDS
xspd = (rightKey - leftKey) * move_speed;
yspd += grav;

 
 //keep fall speed same
yspd = clamp(yspd, -20, 12);

// -------- COLLISION CHECKS (separated by axis) --------

 //X collision resolve only if moving
if (xspd != 0 && place_meeting(x + xspd, y, obj_solid)) {
    var _px = sign(xspd);
    while (!place_meeting(x + _px, y, obj_solid)) {
        x += _px;
    }
    xspd = 0;
}
if dying == false
x += xspd;

 //Y collision resolve only if moving
if (yspd != 0 && place_meeting(x, y + yspd, obj_solid)) {
    var _py = sign(yspd);
    while (!place_meeting(x, y + _py, obj_solid)) {
        y += _py;
    }
    yspd = 0;
}


//collision for one-way platforms
if (yspd > 0 && place_meeting(x, y + yspd, obj_oneway) && !place_meeting(x, y, obj_oneway)) {
    var _py = sign(yspd);
    while (!place_meeting(x, y + _py, obj_oneway)) {
        y += _py;
    }
    yspd = 0;
}
if dying == false
y += yspd

//-------- STATE AFTER MOVEMENT --------
var grounded   = place_meeting(x, y + 5, obj_solid) or place_meeting(x, y + 5, obj_oneway);
var wall_left  = place_meeting(x - 5, y, obj_solid);
var wall_right = place_meeting(x + 5, y, obj_solid);
var on_wall    = !grounded && (wall_left || wall_right);

// Coyote upkeep + ground refill
if (grounded) {
    coyote      = coyote_max;
    air_current = air_number;  // refill air jumps only when grounded
} else {
    coyote = max(coyote - 1, 0);
}

//-------- WALL MECHANICS --------
if (wall_lock > 0) wall_lock--;

//stop movement at wall to make movement feel more natural
if (wall_left && xspd < 0)  xspd = 0;
if (wall_right && xspd > 0) xspd = 0;

//Wall slide
if (on_wall && yspd > 0) {
    yspd = min(yspd, wall_slide_max);
}

//Wall jump
if (!did_jump && jumpKeyPressed && on_wall && wall_lock == 0) {
    audio_play_sound(snd_wall_jump, 1, false)
	did_jump = true;
	global.jumpshift = true
    yspd = -jump_speed;
    xspd = (wall_left ? +1 : -1) * wall_jump_push;
		
//Nudge 1px away so the X-collision step doesn’t immediately zero the push
x += (wall_left ? 1 : -1);
    }

// -------- NORMAL JUMPS --------
if (!did_jump && jumpKeyPressed) {
    if (grounded || coyote > 0) {
        audio_play_sound(snd_jump, 1, false)
		did_jump = true;
		global.jumpshift = true
        yspd = -jump_speed;
        coyote = 0; // consume coyote
        
    }
}

//image scaling
if not global.lights_out {
if (xspd > 0)      image_xscale = 1;
else if (xspd < 0) image_xscale = -1;
}

// Room bounds
if (bbox_left < 0)           x -= bbox_left;
if (bbox_right > room_width)  x -= (bbox_right - room_width);

//respawn
if (!dying && place_meeting(x, y, obj_hazard)) {
    
	dying        = true;


// single pop upward
var POP = 6;        
xspd = 0;
yspd = 0;
x += 0;
y -= POP;
}





//character animations
if not global.lights_out {
    if rightKey != 0 or leftKey != 0 or jumpKeyPressed != 0 or downkey != 0 {
        
        if jumpKeyPressed {
            sprite_index = spr_player_jump;	
        }
        else if (rightKey or leftKey) and (place_meeting(x, y + 1, obj_solid) or (place_meeting(x, y + 1, obj_oneway))) {
            sprite_index = spr_player;
        }
        else if downkey and (place_meeting(x, y + 1, obj_solid) or (place_meeting(x, y + 1, obj_oneway))) {
            sprite_index = spr_player_duck;
        }
        
        }
     else if (place_meeting(x, y + 1, obj_solid) or (place_meeting(x, y + 1, obj_oneway))) {
            sprite_index = spr_player_idle;
	 }
		if dying == true {
            sprite_index = spr_player_die;
        }
        
}

if global.lights_out {
	image_xscale = 1
	if rightKey != 0 or leftKey != 0 or jumpKeyPressed != 0 or downkey != 0 {
		
	if leftKey {
		sprite_index = spr_eyesleft
	}
	else if rightKey{
		sprite_index = spr_eyesright
	}
	else if downkey {
		sprite_index = spr_eyesdown
	}
} else{
	sprite_index = spr_eyes
}

if dying == true {
	sprite_index = spr_player_die
}
}

if global.ghuckdeath == true {
	dying = true
}