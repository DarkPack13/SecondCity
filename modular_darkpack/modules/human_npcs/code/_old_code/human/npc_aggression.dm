/mob/living/carbon/human/npc/proc/aggro_npc(mob/living/victim, attacked = FALSE)
	if (stat == DEAD)
		return
	if (attacked && danger_source != victim)
		GLOB.move_manager.stop_looping(src)
	if (victim == src)
		return
	if (isnpc(victim))
		return

	// If the victim doesn't appear dead, enter combat mode and set
	// them as the NPC's danger source.
	if (!HAS_TRAIT(victim, TRAIT_DEATHCOMA))
		set_combat_mode(TRUE)
		if (move_intent == MOVE_INTENT_WALK)
			toggle_move_intent()

		danger_source = victim
		if(attacked)
			last_attacker = victim
			if(health != last_health)
				last_health = health
				last_damager = victim

	if (!can_npc_move())
		return
	if ((last_antagonised + 5 SECONDS) >= world.time)
		return
	last_antagonised = world.time

	if (prob(50))
		if (!my_weapon && prob(50))
			emote("scream")
		else
			realistic_say(pick(socialrole.help_phrases))

/mob/living/carbon/human/npc/proc/end_combat()
	danger_source = null
	if (has_weapon)
		if (get_active_held_item() == my_weapon)
			npc_stow_weapon()
		else
			has_weapon = FALSE
	walktarget = ChoosePath()

	set_combat_mode(FALSE)
	if (move_intent == MOVE_INTENT_RUN)
		toggle_move_intent()
