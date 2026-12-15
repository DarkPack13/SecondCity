/datum/preference/choiced/subsplat
	abstract_type = /datum/preference/choiced/subsplat
	savefile_identifier = PREFERENCE_CHARACTER
	category = PREFERENCE_CATEGORY_FEATURES
	priority = PREFERENCE_PRIORITY_WORLD_OF_DARKNESS
	must_be_accessible = TRUE
	should_generate_icons = TRUE

	var/subsplat_type

/datum/preference/choiced/subsplat/init_possible_values()
	// DARKPACK TODO - implement whitelisting
	return get_subsplat_group_names(subsplat_type)

/datum/preference/choiced/subsplat/is_accessible(datum/preferences/preferences)
	. = ..()

	var/datum/splat/selected_splat = get_splat_prototype(preferences.read_preference(/datum/preference/choiced/splats))
	if (!(subsplat_type in selected_splat?.subsplat_slots))
		return FALSE

	return .

/datum/preference/choiced/subsplat/post_set_preference(mob/user, value)
	var/datum/subsplat/subsplat = get_subsplat_singleton(value)
	subsplat?.show_lore(user)

/datum/preference/choiced/subsplat/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	var/joining_round = !isdummy(target)
	var/datum/subsplat/subsplat = get_subsplat_singleton(value)
	if (!subsplat)
		return
	target.set_subsplat_fuzzy(subsplat.type, joining_round)
