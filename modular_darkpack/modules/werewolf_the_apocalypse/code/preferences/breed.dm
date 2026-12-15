/datum/preference/choiced/subsplat/fera_breed
	abstract_type = /datum/preference/choiced/subsplat/fera_breed
	main_feature_name = "Breed"

/datum/preference/choiced/subsplat/fera_breed/icon_for(value)
	var/datum/universal_icon/breed_icon = uni_icon('icons/effects/effects.dmi', "nothing")

	var/datum/subsplat/werewolf/breed_form/breed_form = get_fera_breed_form(value)
	breed_form.generation_pref_icon(breed_icon)

	return breed_icon

/datum/preference/choiced/subsplat/fera_breed/garou
	savefile_key = "garou_breed"

	subsplat_type = /datum/subsplat/werewolf/breed_form/garou

/datum/preference/choiced/subsplat/fera_breed/coeax
	savefile_key = "corax_breed"

	subsplat_type = /datum/subsplat/werewolf/breed_form/corax
