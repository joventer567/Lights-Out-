if (global.lights_out && !global._blackout_applied) {
    global._blackout_applied = true;

    // Hide most instances
    with (all) {
        if (object_index != obj_ghost_teleport &&object_index != obj_battery45 && object_index != obj_battery44 && object_index != obj_battery43 && object_index != obj_battery42 && object_index != obj_battery41 && object_index != obj_battery35 && object_index != obj_battery34 && object_index != obj_battery33 && object_index != obj_battery32 && object_index != obj_battery31 && object_index != obj_battery25 && object_index != obj_battery24 && object_index != obj_battery23 && object_index != obj_battery22 && object_index != obj_battery21 && object_index != obj_battery15 && object_index != obj_battery14 && object_index != obj_battery13 && object_index != obj_battery12 && object_index != obj_battery11 && object_index != obj_ghost_summoner_right && object_index != obj_ghost_summoner_left && object_index != obj_ghost_summoner_up && object_index != obj_ghost_summoner_down && object_index != obj_fire_dark_nosound && object_index != obj_fire_dark && object_index != obj_ghost_left && object_index != obj_ghost_down && object_index != obj_ghost_up && object_index != obj_ghost_right && object_index != obj_battery && object_index != obj_player && object_index != obj_door && object_index != obj_ghost_still && object_index != obj_controller && object_index != obj_ghost) {
            visible = false;
        }
    }

    // Hide layer names explicitly
    var lid;
    lid = layer_get_id("Background"); if (lid != -1) layer_set_visible(lid, false);
    lid = layer_get_id("Tiles_1");    if (lid != -1) layer_set_visible(lid, false);
	lid = layer_get_id("Tiles_2");    if (lid != -1) layer_set_visible(lid, false);
}