/datum/subsplat/werewolf/tribe
	abstract_type = /datum/subsplat/werewolf/tribe

	//var/tribe_trait

/proc/get_fera_tribe(tribe_identifier)
	RETURN_TYPE(/datum/subsplat/werewolf/tribe)

	return astype(get_subsplat_singleton(tribe_identifier), /datum/subsplat/werewolf/tribe)

/mob/living/proc/get_our_tribe()
	RETURN_TYPE(/datum/subsplat/werewolf/tribe)

	return get_subsplat_fuzzy(/datum/subsplat/werewolf/tribe)

/mob/living/proc/is_tribe(tribe_type)
	return is_subsplat_fuzzy(tribe_type)

/datum/subsplat/werewolf/tribe/proc/psychomania_effect(mob/living/target, mob/living/owner)
	var/datum/splat/werewolf/shifter/garou_splat = get_shifter_splat(target)
	if(garou_splat?.rage > 4)
		target.playsound_local(target, "modular_darkpack/modules/powers/sounds/daimonion_laughs/demonlaugh1.ogg", 50, FALSE)
		to_chat(target, span_cult("THE WYRMFOE IS ALL AROUND ME"))
		new /datum/hallucination/delusion(target, TRUE, "dancer", 200, 0)
		target.trigger_rage_frenzy()
	else
		to_chat(target, span_cult("I can feel a overwhelming presence.. I NEED TO RUN!!"))
		new /obj/effect/client_image_holder/baali_demon/wyrm(get_turf(target), list(target))
		target.playsound_local(target, "modular_darkpack/modules/powers/sounds/daimonion_laughs/demonlaugh2.ogg", 50, FALSE)
