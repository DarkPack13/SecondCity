/mob/Initialize(mapload)
	. = ..()
	if(has_emotion)
		AddComponent(/datum/component/aura)


// Player-controlled Perching

#define PERCH_SOURCE "perched"

/mob/living/proc/start_perching(atom/target)
	if(HAS_TRAIT(src, TRAIT_PERCHED))
		balloon_alert(src, "already perched!")
		return FALSE

	if(ishuman(target))
		return perch_on_human(target)

	forceMove(get_turf(target))
	toggle_perched(perched = TRUE)
	RegisterSignal(src, COMSIG_MOVABLE_MOVED, PROC_REF(after_move))
	return TRUE

/mob/living/proc/after_move(atom/source)
	SIGNAL_HANDLER

	UnregisterSignal(src, COMSIG_MOVABLE_MOVED)
	toggle_perched(perched = FALSE)

/mob/living/proc/perch_on_human(mob/living/carbon/human/target)
	if(LAZYLEN(target.buckled_mobs) >= target.max_buckled_mobs)
		balloon_alert(src, "can't perch on them!")
		return FALSE

	forceMove(get_turf(target))
	if(!target.buckle_mob(src, TRUE))
		return FALSE

	to_chat(src, span_notice("You sit on [target]'s shoulder."))
	toggle_perched(perched = TRUE)
	RegisterSignal(src, COMSIG_LIVING_SET_BUCKLED, PROC_REF(on_unbuckle))
	return TRUE

/mob/living/proc/on_unbuckle(mob/living/source, atom/movable/new_buckled)
	SIGNAL_HANDLER

	if(new_buckled)
		return
	UnregisterSignal(src, COMSIG_LIVING_SET_BUCKLED)
	toggle_perched(perched = FALSE)

/mob/living/proc/toggle_perched(perched)
	if(!perched)
		REMOVE_TRAIT(src, TRAIT_PERCHED, PERCH_SOURCE)
		remove_offsets(PERCH_SOURCE)
	else
		ADD_TRAIT(src, TRAIT_PERCHED, PERCH_SOURCE)
		add_offsets(PERCH_SOURCE, y_add = 9)
	update_appearance(UPDATE_ICON_STATE)

#undef PERCH_SOURCE
