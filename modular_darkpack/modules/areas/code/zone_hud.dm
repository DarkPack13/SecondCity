#define ui_zone_hud "WEST:6,SOUTH+5:-16"
/atom/movable/screen/zone_hud
	name = "zone"
	icon = 'modular_darkpack/modules/areas/icons/zone_hud_small.dmi'
	icon_state = "masquerade"
	alpha = 122
	screen_loc = ui_zone_hud

	maptext_width = 96
	maptext_height = 24
	maptext_x = 30
	maptext_y = 8

/atom/movable/screen/zone_hud/Click(location, control, params)
	if(isliving(hud.mymob))
		var/mob/living/bloodbag = hud.mymob
		var/area/vtm/user_area = get_area(bloodbag)
		bloodbag.update_zone_hud(bloodbag, user_area)
		if(!istype(user_area))
			return

		// If a ghost clicks on our hud, display it to then, not us.
		if(user_area.ambience_message)
			to_chat(usr, span_notice("<i>[user_area.ambience_message]</i>"))

	return ..()

/atom/movable/screen/zone_hud_secret
	alpha = 122
	screen_loc = ui_zone_hud

	maptext_width = 96
	maptext_height = 24
	maptext_x = 30
	maptext_y = 0
	color = "#727272"


/mob/proc/update_zone_hud(mob/source, area/new_area)
	SIGNAL_HANDLER

	if(!istype(new_area, /area/vtm))
		return

	var/in_the_know = FALSE
	if(issupernatural(src) || isobserver(src))
		in_the_know = TRUE

	var/atom/movable/screen/zone_hud = hud_used?.screen_objects[HUD_MOB_ZONE]
	if(!zone_hud)
		return
	var/area/vtm/our_area = new_area
	zone_hud.icon_state = "[our_area.zone_type]"
	zone_hud.maptext = MAPTEXT(our_area.name)

	// if we have no ambience message no behavoir happens when you click.
	if(our_area.ambience_message)
		zone_hud.mouse_over_pointer = MOUSE_HAND_POINTER
	else
		zone_hud.mouse_over_pointer = zone_hud::mouse_over_pointer

	var/atom/movable/screen/zone_hud_secret = hud_used?.screen_objects[HUD_MOB_ZONE_SECRET]
	if(!zone_hud_secret)
		return
	var/secret_text
	switch(our_area.zone_type)
		if(ZONE_NO_MASQUERADE)
			secret_text = "Combat"
		if(ZONE_MASQUERADE)
			if(in_the_know)
				secret_text = "Masquerade"
			else
				secret_text = "Neutral"
		if(ZONE_ELYSIUM)
			if(in_the_know)
				secret_text = "Elysium"
			else
				secret_text = "Safe"
	zone_hud_secret.maptext = MAPTEXT(secret_text)

#undef ui_zone_hud
