/obj/effect/decal/snow
	abstract_type = /obj/effect/decal/snow
	name = "snow"
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	resistance_flags = NONE // Fire breaks these

/obj/effect/decal/snow/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/footstep_override, footstep = FOOTSTEP_SNOW)

	var/turf/open/my_turf = get_turf(src)
	if(istype(my_turf))
		// We cant even see these.
		// I would rather you could tho..
		my_turf.leave_footprints = FALSE

/obj/effect/decal/snow/Destroy(force)
	. = ..()

	var/turf/open/my_turf = get_turf(src)
	if(istype(my_turf))
		my_turf.leave_footprints = my_turf::leave_footprints
		// my_turf.clear_footprints() // If me make snow track footprints make sure to clear it when you destory it.

/obj/effect/decal/snow/covering
	name = "snow"
	icon = 'modular_darkpack/modules/walls/icons/floors.dmi'
	icon_state = "snow1"
	base_icon_state = "snow"
	layer = LOW_FLOOR_LAYER
	var/sprite_states = 14

/obj/effect/decal/snow/covering/Initialize(mapload)
	. = ..()
	var/turf/my_turf = get_turf(src)
	layer = my_turf.layer+0.001 // Replicates old behavoir
	if(sprite_states)
		icon_state = "[base_icon_state][rand(1, sprite_states)]"

/obj/effect/decal/snow/covering/rail
	icon_state = "snow_rails"
	base_icon_state= "snow_rails"
	sprite_states = null

/obj/effect/decal/snow/overlay
	icon = 'modular_darkpack/modules/decor/icons/decals.dmi'
	icon_state = "snow_overlay"
	alpha = 200


/// In an area or holliday that means its affected by snow.
/proc/is_snowed(atom/checking)
	var/area/my_area = get_area(checking)
	if(istype(my_area))
		if(my_area.force_snow)
			return TRUE
		if(my_area.outdoors && check_holidays(FESTIVE_SEASON))
			return TRUE
	return FALSE

ADMIN_VERB_CUSTOM_EXIST_CHECK(clear_all_snow_admin)
	return !!check_holidays(FESTIVE_SEASON)

ADMIN_VERB(clear_all_snow_admin, R_FUN, "Clear All Snow", "Removal all snow.", ADMIN_CATEGORY_EVENTS)
	log_admin("[key_name(user)] removed all snow.")
	message_admins("[key_name_admin(user)] removed all snow.")
	clear_all_snow()

	BLACKBOX_LOG_ADMIN_VERB("Clear All Snow")

/// Primarly an admin proc to clear MOST snow effects. Not complete or efficent
/proc/clear_all_snow()
	for(var/datum/weather/current_weather as anything in SSweather.processing)
		if(current_weather in SSweather.processing)
			current_weather.end()

	// This is NOT all snow effects. stuff like map decals and lampposts have hardcoded icon states I dont want to mess with or find.
	for(var/obj/effect/decal/snow/snow_decal in world)
		var/area/my_area = get_area(checking)
		if(istype(my_area) && my_area.force_snow)
			continue
		qdel(snow_decal)
		CHECK_TICK
