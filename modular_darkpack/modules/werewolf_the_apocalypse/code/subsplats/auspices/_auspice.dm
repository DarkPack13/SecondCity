

/datum/subsplat/werewolf/auspice
	abstract_type = /datum/subsplat/werewolf/auspice

	var/start_rage

	var/moons_born_under = list()

/datum/subsplat/werewolf/auspice/on_gain(mob/living/carbon/human/gaining_mob, datum/splat/gaining_splat, joining_round)
	. = ..()
	var/datum/splat/werewolf/werewolf_splat = astype(gaining_splat)
	werewolf_splat.adjust_rage(start_rage)

/datum/subsplat/werewolf/auspice/proc/rank_requirments(list/renown)
	return 0

/proc/get_fera_auspice(auspice_identifier)
	RETURN_TYPE(/datum/subsplat/werewolf/auspice)

	return astype(get_subsplat_singleton(auspice_identifier), /datum/subsplat/werewolf/auspice)

/proc/get_auspices()
	RETURN_TYPE(/list/datum/subsplat/werewolf/auspice)

	return get_subsplat_group(/datum/subsplat/werewolf/auspice)

/proc/get_auspice_names()
	RETURN_TYPE(/list)

	return get_subsplat_group_names(/datum/subsplat/werewolf/auspice)

/**
 * Gives the human a Auspice, applying
 * on_gain effects and post_gain effects if the
 * parameter is true. Can also remove Auspices
 * with or without a replacement, and apply
 * on_lose effects. Will have no effect the human
 * is being given the Auspice it already has.
 *
 * Arguments:
 * * setting_auspice - Typepath or Auspice singleton to give to the human
 * * joining_round - If this Auspice is being given at roundstart and should call on_join_round
 */
/mob/living/carbon/human/proc/set_auspice(setting_auspice, joining_round)
	RETURN_TYPE(/datum/subsplat/werewolf/auspice)

	return set_subsplat(/datum/splat/werewolf/shifter, /datum/subsplat/werewolf/auspice, setting_auspice, joining_round)

/mob/living/proc/get_our_auspice()
	RETURN_TYPE(/datum/subsplat/werewolf/auspice)

	return get_subsplat(/datum/splat/werewolf/shifter, /datum/subsplat/werewolf/auspice)

/mob/living/proc/is_auspice(auspice_type)
	return is_subsplat(/datum/splat/werewolf/shifter, /datum/subsplat/werewolf/auspice, auspice_type)
