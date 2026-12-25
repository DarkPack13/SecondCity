/// Player-controlled Perching ///
// Everything is just a weirdly shaped parrot

/mob/living/proc/perch(atom/target)
	// Scuffed but the perched trait doesn't catch offsets in time
	ADD_TRAIT(src, TRAIT_PERCH_ATTEMPT, REF(src))
	addtimer(TRAIT_CALLBACK_REMOVE(src, TRAIT_PERCH_ATTEMPT, REF(src)), 1 SECONDS)

	if (HAS_TRAIT(src, TRAIT_PARROT_PERCHED))
		balloon_alert(src, "already perched!")
		return FALSE

	if (iszulo(target))
		balloon_alert(src, "can't perch on them!")
		return FALSE

	if (ishuman(target))
		return begin_perching(target)

	if (!ishuman(target))
		return FALSE

	forceMove(get_turf(target))
	perch_toggle(perched = TRUE)
	RegisterSignal(src, COMSIG_MOVABLE_MOVED, PROC_REF(after_perch))
	return TRUE

/mob/living/proc/after_perch(atom/source)
	SIGNAL_HANDLER

	UnregisterSignal(src, COMSIG_MOVABLE_MOVED)
	perch_toggle(perched = FALSE)

/mob/living/proc/begin_perching(mob/living/carbon/human/target)
	if (LAZYLEN(target.buckled_mobs) >= target.max_buckled_mobs)
		balloon_alert(src, "there's something in the way!")
		return FALSE

	forceMove(get_turf(target))
	if (!target.buckle_mob(src, TRUE))
		return FALSE

	// Ground flyers if perched
	if (HAS_TRAIT(src, TRAIT_MOVE_FLYING))
		src.remove_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)

	to_chat(src, span_notice("You sit on [target]'s shoulder."))
	perch_toggle(perched = TRUE)
	RegisterSignal(src, COMSIG_LIVING_SET_BUCKLED, PROC_REF(perch_buckling))
	return TRUE

/mob/living/proc/perch_buckling(mob/living/source, atom/movable/new_buckled)
	SIGNAL_HANDLER

	if (new_buckled)
		return
	UnregisterSignal(src, COMSIG_LIVING_SET_BUCKLED)
	perch_toggle(perched = FALSE)

#define PERCH_SOURCE "perched"

// Add/Remove offsets here if needed
/mob/living/proc/perch_toggle(perched)
	if (!perched)
		REMOVE_TRAIT(src, TRAIT_PARROT_PERCHED, PERCH_SOURCE)
		//remove_offsets(PERCH_SOURCE, perch_offsets)
		//remove_offsets(get_rider_offsets_and_layers)
	else
		ADD_TRAIT(src, TRAIT_PARROT_PERCHED, PERCH_SOURCE)
		//add_offsets(PERCH_SOURCE, perch_offsets)
	update_appearance(UPDATE_ICON_STATE)

#undef PERCH_SOURCE


/// Offset and layer handling ///
// Putting a pen in this for a moment
// Also so I remember - fix simplemob raven/crow lay sprites
// Also maybe check corax gun message l8r might be able to do it outside of that proc

/mob/proc/perching_offset(list/offset_data) // list(dir = x, y, layer)
	offset_data = list(
			TEXT_NORTH = list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			TEXT_SOUTH = list(0, 0, MOB_BELOW_PIGGYBACK_LAYER),
			TEXT_EAST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			TEXT_WEST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
		)
	return offset_data

//datum/component/riding/creature/human/proc/perching_offsets_and_layers(pass_index, mob/offsetter) as /list // list(dir = x, y, layer)
//	RETURN_TYPE(/list)
//		return = offsetter.perching_offset()

/mob/living/basic/bat/perching_offset(list/offset_data)
	// Bats
	var/static/list/bat = list(
			TEXT_NORTH = list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			TEXT_SOUTH = list(0, 0, MOB_BELOW_PIGGYBACK_LAYER),
			TEXT_EAST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			TEXT_WEST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
		)
