/// Subsplats whose subtypes' names and singletons should be easily fetchable as a list
GLOBAL_LIST_INIT(subsplat_group_types, list(
	/datum/subsplat/vampire_clan,
	/datum/subsplat/werewolf/breed_form,
	/datum/subsplat/werewolf/tribe,
	/datum/subsplat/werewolf/auspice
))

/// Associative list of subsplat names to typepaths
GLOBAL_ALIST_INIT(subsplat_list, init_subsplat_list())
/// Associative list of subsplat typepaths to singletons
GLOBAL_ALIST_EMPTY(subsplats)
/// Associative list of group typepaths to lists of subsplat names in those groups
GLOBAL_ALIST_EMPTY(subsplat_group_names)
/// Associative list of group typepaths to lists of subsplats in those groups
GLOBAL_ALIST_EMPTY(subsplat_groups)

/// Creates an assoc list indexed by the name of the subsplat
/proc/init_subsplat_list()
	for (var/group in GLOB.subsplat_group_types)
		GLOB.subsplat_group_names[group] = list()
		GLOB.subsplat_groups[group] = list()

	var/list/subsplat_list = alist()
	for (var/datum/subsplat/subsplat_type as anything in valid_subtypesof(/datum/subsplat))
		var/datum/subsplat/singleton = new subsplat_type()

		subsplat_list[subsplat_type::name] = subsplat_type
		GLOB.subsplats[subsplat_type] = singleton

		for (var/group in GLOB.subsplat_group_types)
			if (!istype(singleton, group))
				continue

			GLOB.subsplat_group_names[group] += singleton.name
			GLOB.subsplat_groups[group] += singleton

	return subsplat_list
