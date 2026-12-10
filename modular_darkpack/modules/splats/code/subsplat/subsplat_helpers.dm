/**
 * Gets the singleton of a subsplat from its name, typepath, or returns the argument if
 * already given a subsplat singleton.
 *
 * Arguments:
 * * identifier - Name, typepath, or singleton of the subsplat being retrieved
 */
/proc/get_subsplat(identifier)
	RETURN_TYPE(/datum/subsplat)

	if (ispath(identifier, /datum/subsplat))
		return GLOB.subsplats[identifier]

	if (istext(identifier))
		return GLOB.subsplats[GLOB.subsplat_list[identifier]]

	if (istype(identifier, /datum/subsplat))
		return identifier

	CRASH("Invalid identifier [identifier] given to get_subsplat()")

/**
 * Gets the singletons of a group of subsplats from its group base type.
 */
/proc/get_subsplat_group(group_type)
	RETURN_TYPE(/list/datum/subsplat)

	return GLOB.subsplat_groups[group_type]

/**
 * Gets the names of a group of subsplats from its group base type.
 */
/proc/get_subsplat_group_names(group_type)
	RETURN_TYPE(/list)

	return GLOB.subsplat_group_names[group_type]
