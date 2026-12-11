/**
 * Gets the prototype of a splat from its id, typepath, or returns the argument if already
 * given a prototype. Basically just a copy of /proc/get_subsplat_singleton()
 *
 * Arguments:
 * * identifier - Name, typepath, or prototype of the splat being retrieved
 */
/proc/get_splat_prototype(identifier)
	RETURN_TYPE(/datum/splat)

	if (ispath(identifier, /datum/splat))
		return GLOB.splat_prototypes[identifier]

	if (istext(identifier))
		return GLOB.splat_prototypes[GLOB.splat_list[identifier]]

	if (istype(identifier, /datum/splat))
		return identifier

	return null
