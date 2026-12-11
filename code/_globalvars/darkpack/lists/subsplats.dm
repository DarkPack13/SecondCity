// These are actually alists but I have to do this so they don't initialize after being set
/// Associative list of subsplat names to typepaths
GLOBAL_LIST(subsplat_list)
/// Associative list of subsplat typepaths to singletons
GLOBAL_LIST(subsplats)
/// Associative list of group typepaths to lists of subsplat names in those groups
GLOBAL_LIST(subsplat_group_names)
/// Associative list of group typepaths to lists of subsplats in those groups
GLOBAL_LIST(subsplat_groups)

/**
 * Initializes global lists of subsplat names, typepaths, groups, and singletons.
 *
 * Called by /proc/init_splat_list() so that it can pass the required groups of subsplats
 * (all subsplats appearing at least once in a /datum/splat/var/list/subsplat_slots list)
 */
/proc/init_subsplat_lists(list/subsplat_slots)
	GLOB.subsplat_list = alist()
	GLOB.subsplats = alist()
	GLOB.subsplat_group_names = alist()
	GLOB.subsplat_groups = alist()

	for (var/group in subsplat_slots)
		GLOB.subsplat_group_names[group] = list()
		GLOB.subsplat_groups[group] = list()

	for (var/datum/subsplat/subsplat_type as anything in valid_subtypesof(/datum/subsplat))
		var/datum/subsplat/singleton = new subsplat_type()

		GLOB.subsplat_list[subsplat_type::name] = subsplat_type
		GLOB.subsplats[subsplat_type] = singleton

		for (var/group in subsplat_slots)
			if (!istype(singleton, group))
				continue

			GLOB.subsplat_group_names[group] += singleton.name
			GLOB.subsplat_groups[group] += singleton
