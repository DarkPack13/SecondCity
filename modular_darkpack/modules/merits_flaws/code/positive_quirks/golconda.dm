#define MORALITY_REQUIRED 7

/datum/quirk/darkpack/golconda
	name = "Golconda"
	desc = {"You have mastered the beast to such an extent that it no longer controls your actions.
			Golconda is an incredibly rare trait that requires having knowledge of your true being,
			making amends with all previous mistakes, always seeking to protect those weaker than you,
			and making the world around you a better place, all over the course of a long
			period of time while maintaining high humanity and conscience the whole way through.
			People who seek Golconda typically do not hang around other Kindred without proper reason.
			This puts heavy expectations on roleplay."}

	//I'm running purely off of core here, otherwise we'll be bogged in interpretations for the rest of time.
	ttrpg_sources = list(/datum/source_book/vtm20 = 299)
	value = 10
	mob_trait = TRAIT_GOLCONDA
	gain_text = span_notice("You feel as if you've achieved a higher state of being.")
	lose_text = span_notice("You fell out of your higher state of being.")
	icon = FA_ICON_SUN
	failure_message = "You feel as if you've just lost purpose."
	allowed_splats = list(SPLAT_KINDRED)

/datum/quirk/darkpack/golconda/is_prefs_appropriate(datum/preferences/prefs)
	. = ..()
	if(!.)
		return FALSE
	var/datum/st_stat/morality_path/morality/stat_morality = prefs.preference_storyteller_stats[STAT_MORALITY]
	if((stat_morality?.morality_path?.alignment != MORALITY_HUMANITY || stat_morality?.get_score() < MORALITY_REQUIRED))
		return FALSE
	return .

/datum/quirk/darkpack/golconda/add(client/client_source)
	. = ..()
	RegisterSignal(quirk_holder, COMSIG_LIVING_CHANGED_HUMANITY, PROC_REF(on_path_hit))

/datum/quirk/darkpack/golconda/remove()
	UnregisterSignal(quirk_holder, COMSIG_LIVING_CHANGED_HUMANITY)

///Called when a Kindred's morality changes.
/datum/quirk/darkpack/golconda/proc/on_path_hit(mob/living/carbon/human/owner, humanity_change, new_humanity)
	SIGNAL_HANDLER
	if(new_humanity < MORALITY_REQUIRED)
		owner.remove_quirk(/datum/quirk/darkpack/golconda)

#undef MORALITY_REQUIRED
