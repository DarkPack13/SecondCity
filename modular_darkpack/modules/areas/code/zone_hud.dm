#define ui_zone_hud "WEST:6,SOUTH+5:-16"
/atom/movable/screen/zone_hud
	name = "zone"
	icon = 'modular_darkpack/modules/areas/icons/zone_hud.dmi'
	icon_state = "masquerade"
	alpha = 122
	screen_loc = ui_zone_hud

	maptext_width = 96
	maptext_height = 24
	maptext_x = 30
	maptext_y = 8

/atom/movable/screen/zone_hud/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	update_appearance(UPDATE_ICON)

/atom/movable/screen/zone_hud/Click(location, control, params)
	if(!hud.mymob)
		var/area/vtm/user_area = get_area(hud.mymob)
		if(!istype(user_area))
			return

		// If a ghost clicks on our hud, display it to then, not us.
		if(user_area.ambience_message)
			to_chat(usr, span_notice("<i>[user_area.ambience_message]</i>"))

	return ..()

/atom/movable/screen/zone_hud/update_icon_state()
	. = ..()
	if(!hud?.mymob)
		return

	var/mob/owner = hud.mymob
	var/area/vtm/my_area = get_area(owner)
	if(!istype(my_area))
		icon_state = null
		maptext = null
		return

	icon_state = "[my_area.zone_type]"
	maptext = MAPTEXT(my_area.name)

	// if we have no ambience message no behavoir happens when you click.
	if(my_area.ambience_message)
		mouse_over_pointer = MOUSE_HAND_POINTER
	else
		mouse_over_pointer = src::mouse_over_pointer

/atom/movable/screen/zone_hud_secret
	alpha = 122
	screen_loc = ui_zone_hud

	maptext_width = 96
	maptext_height = 24
	maptext_x = 30
	maptext_y = 0
	color = "#727272"

/atom/movable/screen/zone_hud_secret/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	update_appearance(UPDATE_ICON)

/atom/movable/screen/zone_hud_secret/update_icon_state()
	. = ..()
	if(!hud?.mymob)
		return

	var/mob/owner = hud.mymob
	var/area/vtm/my_area = get_area(owner)
	if(!istype(my_area))
		maptext = null
		return

	var/in_the_know = FALSE
	if(issupernatural(owner) || isobserver(owner))
		in_the_know = TRUE

	var/secret_text
	switch(my_area.zone_type)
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
	maptext = MAPTEXT(secret_text)

/mob/proc/update_zone_hud(mob/source, area/new_area)
	SIGNAL_HANDLER

	if(!hud_used)
		return
	hud_used.screen_objects[HUD_MOB_ZONE]?.update_appearance(UPDATE_ICON)
	hud_used.screen_objects[HUD_MOB_ZONE_SECRET]?.update_appearance(UPDATE_ICON)
#undef ui_zone_hud
