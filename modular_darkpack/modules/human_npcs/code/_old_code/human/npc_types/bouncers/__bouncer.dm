/mob/living/carbon/human/npc/bouncer

	//Assigns an ID to NPCs that guard certain doors, must match a barrier's ID
	var/protected_zone_id = "test"

	var/list/denial_phrases = list("I HAVE NO DENIAL PHRASE")
	var/list/entry_phrases = list("I HAVE NO ENTRY PHRASE")
	var/list/police_block_phrases = list("I HAVE NO POLICE BAN PHRASE")
	var/list/block_phrases = list("I HAVE NO BLOCK PHRASE")

	staying = TRUE

	var/left_home_at = 0
	var/walk_home_timer = 2 MINUTES
	var/warp_home_timer = 30 SECONDS


	var/datum/vip_barrier_perm/linked_perm = null

/mob/living/carbon/human/npc/bouncer/Initialize(mapload)
	.=..()

	RegisterSignal(src, COMSIG_MOVABLE_MOVED, PROC_REF(yearn_for_home))
	RegisterSignal(src, COMSIG_MOB_STATCHANGE, PROC_REF(stat_change_process_is_guarding))

	if(SSbouncer_barriers.vip_barrier_perms?[protected_zone_id])
		linked_perm = SSbouncer_barriers.vip_barrier_perms[protected_zone_id]
		linked_perm.add_bouncer(src)
	else if(mapload && SSbouncer_barriers.initialized)
		CRASH("A Bouncer was created for vip_barrier_perms that were not loaded!")

/mob/living/carbon/human/npc/bouncer/Destroy()
	if(linked_perm)
		linked_perm.linked_bouncers -= src
		linked_perm = null

	return ..()

/mob/living/carbon/human/npc/bouncer/on_knockedout_trait_gain(datum/source)
	..()
	set_is_guarding_false()

/mob/living/carbon/human/npc/bouncer/on_immobilized_trait_gain(datum/source)
	..()
	set_is_guarding_false()

/mob/living/carbon/human/npc/bouncer/on_restrained_trait_gain(datum/source)
	..()
	set_is_guarding_false()

/mob/living/carbon/human/npc/bouncer/on_knockedout_trait_loss(datum/source)
	..()
	set_is_guarding_true()

/mob/living/carbon/human/npc/bouncer/on_immobilized_trait_loss(datum/source)
	..()
	set_is_guarding_true()

/mob/living/carbon/human/npc/bouncer/on_restrained_trait_loss(datum/source)
	..()
	set_is_guarding_true()

/mob/living/carbon/human/npc/bouncer/proc/stat_change_process_is_guarding(datum/source, statchange)
	if(statchange >= HARD_CRIT)
		ai_controller?.set_blackboard_key(BB_BOUNCER_IS_GUARDING, FALSE)
	else if (!HAS_TRAIT(src, TRAIT_RESTRAINED) && !HAS_TRAIT(src, TRAIT_KNOCKEDOUT) && !HAS_TRAIT(src, TRAIT_IMMOBILIZED))
		ai_controller?.set_blackboard_key(BB_BOUNCER_IS_GUARDING, TRUE)
		go_home()
	else
		return
	linked_perm.check_barrier_guarded()

/mob/living/carbon/human/npc/bouncer/proc/set_is_guarding_true(datum/source)
	if(stat >= HARD_CRIT)
		return
	ai_controller?.set_blackboard_key(BB_BOUNCER_IS_GUARDING, TRUE)
	go_home()
	linked_perm.check_barrier_guarded()

/mob/living/carbon/human/npc/bouncer/proc/set_is_guarding_false(datum/source)
	ai_controller?.set_blackboard_key(BB_BOUNCER_IS_GUARDING, FALSE)
	linked_perm.check_barrier_guarded()


/mob/living/carbon/human/npc/bouncer/examine(mob/user)
	. = ..()

	if(can_be_reasoned_with() && in_range(src, user))
		var/list/interact_options = list(
			"Persuade for Entry" = image(icon = 'icons/obj/toys/dice.dmi', icon_state = "d10"),
			"Intimidate for Entry" = image(icon = 'icons/obj/toys/dice.dmi', icon_state = "d10")
		)

		var/obj/item/held_item = user.get_active_held_item()
		if(held_item && istype(held_item, /obj/item/card/police))
			interact_options["Show Badge"] = image(icon = held_item.icon, icon_state = held_item.icon_state)
		var/picked_option = show_radial_menu(user, src, interact_options, radius = 38, require_near = TRUE)
		switch(picked_option)
			if("Persuade for Entry")
				to_chat(user, span_notice("You try to talk your way through."))
				linked_perm.notify_barrier_social_bypass(user, src, FALSE, STAT_EMPATHY)
			if("Intimidate for Entry")
				to_chat(user, span_notice("You try to talk your way through."))
				linked_perm.notify_barrier_social_bypass(user, src, FALSE, STAT_INTIMIDATION)
			if("Show Badge")
				to_chat(user, span_notice("You flash your [held_item] as you try to talk your way through."))
				linked_perm.notify_barrier_social_bypass(user, src, TRUE)
