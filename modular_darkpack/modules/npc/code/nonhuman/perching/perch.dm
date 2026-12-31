/*
	Player-controlled Perching
	Everything is just a weirdly shaped parrot
*/

/mob/living/proc/perch(atom/target)
	var/mob/living/living_target = astype(target)
	if(!living_target)
		return

	// Scuffed but perch process takes too long to apply offsets on first perch
	ADD_TRAIT(src, TRAIT_PERCH_ATTEMPT, REF(src))
	addtimer(TRAIT_CALLBACK_REMOVE(src, TRAIT_PERCH_ATTEMPT, REF(src)), 1 SECONDS)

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
		src.perching_icon_update()
	else
		ADD_TRAIT(src, TRAIT_PARROT_PERCHED, PERCH_SOURCE)
		src.perching_icon_update()

#undef PERCH_SOURCE

/// Update to our perching sprite if available
/mob/living/proc/perching_icon_update()
	if(ishuman(src))
		var/mob/living/carbon/percher = src
		percher.update_body_parts()
	else
		src.update_icon(UPDATE_ICON)

/// Offset and layer handling ///
// Simplemob Corvid overlays need to account for resting - INVESTIGATE

// Bats get deleted on death somehow?
// Find a standard offset adjustment for giant/short traited characters

// Otherwise need non-code-wise;
// 4x Bunny held ; crow perched
// and also offset measurements
// fix component removal on element

// unfuckle snails and make protean crow not mute
// make non-cawcaphony default to primal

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

// Corvid (Raven & Crow)
/mob/living/basic/corvid/perching_offset(mob/living/carbon/human/seat)
	var/list/corvid_offsets = GLOB.perching_offsets[/mob/living/basic/corvid]
	var/species = corvid_offsets[seat.dna.species.type] || corvid_offsets[PERCH_ON_HUMANOID]
	return species[seat.resting ? PERCH_ON_RESTING : PERCH_ON_STANDING]

// Corax
/mob/living/carbon/human/perching_offset(mob/living/carbon/human/seat)
	var/list/corax_offsets = GLOB.perching_offsets[/mob/living/basic/corvid]
	var/species = corax_offsets[seat.dna.species.type] || corax_offsets[PERCH_ON_HUMANOID]
	return species[seat.resting ? PERCH_ON_RESTING : PERCH_ON_STANDING]
