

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

/mob/living/proc/get_our_auspice()
	RETURN_TYPE(/datum/subsplat/werewolf/auspice)

	return get_subsplat_fuzzy(/datum/subsplat/werewolf/auspice)

/mob/living/proc/is_auspice(auspice_type)
	return is_subsplat_fuzzy(auspice_type)
