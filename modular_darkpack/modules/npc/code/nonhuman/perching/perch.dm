/*
	Player-controlled Perching
	Everything is just a weirdly shaped parrot
*/

/mob/living/proc/perch(atom/target)
	var/mob/living/living_target = astype(target)
	if(!living_target)
		return

	perch_offset_application()

	if(HAS_TRAIT(src, TRAIT_PARROT_PERCHED))
		balloon_alert(src, "already perched!")
		return FALSE

	if(iszulo(target) || (get_corax_splat(target) && (islupus(target) || iscrinos(target))))
		balloon_alert(src, "can't perch on them!")
		return FALSE

	if(ishuman(target))
		return begin_perching(target)

	if(!ishuman(target))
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
	if(LAZYLEN(target.buckled_mobs) >= target.max_buckled_mobs)
		balloon_alert(src, "there's something in the way!")
		return FALSE

	forceMove(get_turf(target))
	if(!target.buckle_mob(src, TRUE))
		return FALSE

	// Ground flyers if perched
	if(HAS_TRAIT(src, TRAIT_MOVE_FLYING))
		src.remove_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)

	to_chat(src, span_notice("You sit on [target]'s shoulder."))
	perch_toggle(perched = TRUE)
	RegisterSignal(src, COMSIG_LIVING_SET_BUCKLED, PROC_REF(perch_buckling))
	return TRUE

/mob/living/proc/perch_buckling(mob/living/source, atom/movable/new_buckled)
	SIGNAL_HANDLER

	if(new_buckled)
		return
	UnregisterSignal(src, COMSIG_LIVING_SET_BUCKLED)
	perch_toggle(perched = FALSE)

#define PERCH_SOURCE "perched"

// Add/Remove offsets here if needed
/mob/living/proc/perch_toggle(perched)
	if(!perched)
		REMOVE_TRAIT(src, TRAIT_PARROT_PERCHED, PERCH_SOURCE)
		UnregisterSignal(src.buckled, COMSIG_LIVING_SET_BODY_POSITION, PROC_REF(perch_offset_application))
	else
		ADD_TRAIT(src, TRAIT_PARROT_PERCHED, PERCH_SOURCE)
		RegisterSignal(src.buckled, COMSIG_LIVING_SET_BODY_POSITION, PROC_REF(perch_offset_application))
	update_appearance(UPDATE_ICON_STATE)

#undef PERCH_SOURCE

/// Offset and layer handling ///
// Simplemob Corvid overlays need to account for resting - INVESTIGATE
// Corax still regrow lost tongues (re-check)

// Offsets don't get re-applied on shift/rest/stand before action which looks really weird
// Bats get deleted on death somehow?
// Find a standard offset adjustment for giant/short traited characters

// Otherwise need non-code-wise;
// 4x Bunny held ; crow perched
// and also offset measurements
// fix component removal on element

// rest and dead collars look at corgi
// check icon state updating for corax otherwise it works


// This looks scuffed but otherwise either the main perched trait won't apply in time for offsets or changing states won't immediately update offsets
/mob/living/proc/perch_offset_application()
	//addtimer(CALLBACK(src, PROC_REF(perch_offset_application_update), 2 SECONDS))
	ADD_TRAIT(src, TRAIT_PERCH_ATTEMPT, REF(src))
	addtimer(TRAIT_CALLBACK_REMOVE(src, TRAIT_PERCH_ATTEMPT, REF(src)), 1 SECONDS)
	update_appearance(UPDATE_OVERLAYS)

//mob/living/proc/perch_offset_application_update()
	//src.update_transform()

/mob/living/proc/perching_offset(seat) // X, Y, under/over perch sprite
	return list(
			TEXT_NORTH = list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			TEXT_SOUTH = list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			TEXT_EAST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			TEXT_WEST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
		)

// Bat
/mob/living/basic/bat/perching_offset(mob/living/carbon/human/seat)
	var/list/bat_offsets = GLOB.perching_offsets[/mob/living/basic/bat]
	var/species = bat_offsets[seat.dna.species.type] || bat_offsets[PERCH_ON_HUMANOID]
	return species[seat.resting ? PERCH_ON_RESTING : PERCH_ON_STANDING]

// Corax
/mob/living/carbon/human/perching_offset(mob/living/carbon/human/seat)
	var/list/corax_offsets = GLOB.perching_offsets[/datum/species/human/shifter/feral]
	var/species = corax_offsets[seat.dna.species.type] || corax_offsets[PERCH_ON_HUMANOID]
	return species[seat.resting ? PERCH_ON_RESTING : PERCH_ON_STANDING]
