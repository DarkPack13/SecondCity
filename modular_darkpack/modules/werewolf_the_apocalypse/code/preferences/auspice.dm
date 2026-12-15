/datum/preference/choiced/subsplat/fera_auspice
	abstract_type = /datum/preference/choiced/subsplat/fera_auspice
	main_feature_name = "Auspice"

/datum/preference/choiced/subsplat/fera_auspice/icon_for(value)
	var/datum/universal_icon/auspice_icon = uni_icon('icons/effects/effects.dmi', "nothing")
	auspice_icon.blend_icon(uni_icon('modular_darkpack/modules/werewolf_the_apocalypse/icons/auspices.dmi', replacetext(LOWER_TEXT(value), " ", "_")), ICON_OVERLAY)
	return auspice_icon

/datum/preference/choiced/subsplat/fera_auspice/garou
	savefile_key = "garou_auspice"

	subsplat_type = /datum/subsplat/werewolf/auspice/garou
