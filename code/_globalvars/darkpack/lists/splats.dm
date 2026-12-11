/// An assoc list of splat IDs to type paths
GLOBAL_ALIST_INIT(splat_list, init_splat_list())
/// List of all splat prototypes to reference, assoc [type] = prototype
GLOBAL_LIST(splat_prototypes)

/proc/init_splat_list()
	var/list/splat_list = alist()
	GLOB.splat_prototypes = alist()
	var/list/subsplat_slots = list()
	for(var/splat_type in valid_subtypesof(/datum/splat))
		var/datum/splat/prototype = new splat_type()

		splat_list[prototype.id] = splat_type
		GLOB.splat_prototypes[splat_type] = prototype
		if (prototype.subsplat_slots)
			subsplat_slots |= prototype.subsplat_slots

	init_subsplat_lists(subsplat_slots)

	return splat_list

/// An assoc list of species types to their features (from get_features())
GLOBAL_LIST_EMPTY(features_by_splats)
