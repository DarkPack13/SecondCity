/datum/preference/choiced/subsplat/fera_tribe
	abstract_type = /datum/preference/choiced/subsplat/fera_tribe
	main_feature_name = "Tribe"

	subsplat_type = /datum/subsplat/werewolf/tribe

/datum/preference/choiced/subsplat/fera_tribe/icon_for(value)
	var/datum/universal_icon/tribe_icon = uni_icon('icons/effects/effects.dmi', "nothing")
	tribe_icon.blend_icon(uni_icon('modular_darkpack/modules/werewolf_the_apocalypse/icons/tribes.dmi', replacetext(LOWER_TEXT(value), " ", "_")), ICON_OVERLAY)
	return tribe_icon

/datum/preference/choiced/subsplat/fera_tribe/garou
	savefile_key = "garou_tribe"

	subsplat_type = /datum/subsplat/werewolf/tribe/garou

/* // Exist in the changing breeds book.
/datum/preference/choiced/subsplat/fera_tribe/corax
	splat_id = SPLAT_CORAX
	savefile_key = "corax_tribe"

	subsplat_type = /datum/subsplat/werewolf/tribe/corax
*/
