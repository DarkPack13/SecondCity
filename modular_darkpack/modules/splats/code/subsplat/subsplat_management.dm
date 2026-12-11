/mob/living/proc/get_subsplat(splat_type, slot)
	RETURN_TYPE(/datum/subsplat)

	return get_splat(splat_type)?.get_subsplat(slot)

/mob/living/proc/is_subsplat(splat_type, slot, subsplat_type)
	return istype(get_subsplat(splat_type, slot), subsplat_type)

/mob/living/proc/set_subsplat(splat_type, slot, setting_subsplat, joining_round)
	RETURN_TYPE(/datum/subsplat)

	return get_splat(splat_type)?.set_subsplat(slot, setting_subsplat, joining_round)

/mob/living/proc/remove_subsplat(splat_type, slot)
	return get_splat(splat_type)?.remove_subsplat(slot)

/datum/splat/proc/get_subsplat(slot)
	RETURN_TYPE(/datum/subsplat)

	return subsplats[slot]

/datum/splat/proc/set_subsplat(slot, setting_subsplat, joining_round)
	RETURN_TYPE(/datum/subsplat)

	if (!(slot in subsplat_slots))
		return

	var/datum/subsplat/previous_subsplat = get_subsplat(slot)

	// Convert IDs and typepaths to singletons, or just directly assign if already singleton
	var/datum/subsplat/new_subsplat = get_subsplat_singleton(setting_subsplat)

	// Handle losing Clan
	previous_subsplat?.on_lose(owner)

	// new_subsplat can be null, in which case its slot becomes null and on_gain isn't applied
	subsplats[slot] = new_subsplat

	// Gaining Clan effects
	new_subsplat?.on_gain(owner, src, joining_round)

	return new_subsplat

/datum/splat/proc/remove_subsplat(slot)
	set_subsplat(slot, null, null)
