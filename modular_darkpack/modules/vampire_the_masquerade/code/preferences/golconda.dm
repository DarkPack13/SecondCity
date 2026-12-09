/datum/preference/toggle/golconda
	category = PREFERENCE_CATEGORY_MANUALLY_RENDERED
	savefile_key = "golconda"
	savefile_identifier = PREFERENCE_CHARACTER
	can_randomize = FALSE
	default_value = FALSE
	//I'm running purely off of core here, otherwise we'll be bogged in interpretations for the rest of time.
	ttrpg_sources = list(/datum/source_book/vtm20 = 299)

/datum/preference/toggle/golconda/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	if(value)
		ADD_TRAIT(target, TRAIT_GOLCONDA, INNATE_TRAIT)
	else
		REMOVE_TRAIT(target, TRAIT_GOLCONDA, INNATE_TRAIT)
