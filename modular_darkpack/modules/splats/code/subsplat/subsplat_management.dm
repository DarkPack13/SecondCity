/mob/living/proc/get_subsplat(splat_type, slot)
	RETURN_TYPE(/datum/subsplat)

	return get_splat(splat_type)?.get_subsplat(slot)

/mob/living/proc/get_subsplat_fuzzy(subsplat_type)
	RETURN_TYPE(/datum/subsplat)

	var/list/destination = get_destination_for_subsplat(subsplat_type)
	if (!destination)
		return
	return get_subsplat(destination[1], destination[2])

/mob/living/proc/is_subsplat(splat_type, slot, subsplat_type)
	return istype(get_subsplat(splat_type, slot), subsplat_type)

/mob/living/proc/is_subsplat_fuzzy(subsplat_type)
	var/list/destination = get_destination_for_subsplat(subsplat_type)
	if (!destination)
		return
	return is_subsplat(destination[1], destination[2], subsplat_type)

/mob/living/proc/set_subsplat(splat_type, slot, setting_subsplat, joining_round)
	RETURN_TYPE(/datum/subsplat)

	return get_splat(splat_type)?.set_subsplat(slot, setting_subsplat, joining_round)

/mob/living/proc/set_subsplat_fuzzy(setting_subsplat, joining_round)
	RETURN_TYPE(/datum/subsplat)

	var/list/destination = get_destination_for_subsplat(setting_subsplat)
	if (!destination)
		return
	return set_subsplat(destination[1], destination[2], setting_subsplat, joining_round)

/mob/living/proc/get_destination_for_subsplat(subsplat_type)
	RETURN_TYPE(/list)

	for (var/datum/splat/splat in splats)
		for (var/slot in splat.subsplat_slots)
			if (ispath(subsplat_type, slot) || ispath(slot, subsplat_type))
				return list(splat.type, slot)

	return null

/datum/splat/proc/get_subsplat(slot)
	RETURN_TYPE(/datum/subsplat)

	return LAZYACCESS(subsplats, slot)

/datum/splat/proc/set_subsplat(slot, setting_subsplat, joining_round)
	RETURN_TYPE(/datum/subsplat)

	var/datum/subsplat/previous_subsplat = get_subsplat(slot)

	// Convert IDs and typepaths to singletons, or just directly assign if already singleton
	var/datum/subsplat/new_subsplat = get_subsplat_singleton(setting_subsplat)

	// Handle losing Clan
	previous_subsplat?.on_lose(owner)

	// new_subsplat can be null, in which case its slot becomes null and on_gain isn't applied
	if (isnull(subsplats))
		subsplats = alist()
	subsplats[slot] = new_subsplat

	// Gaining Clan effects
	new_subsplat?.on_gain(owner, src, joining_round)

	return new_subsplat
