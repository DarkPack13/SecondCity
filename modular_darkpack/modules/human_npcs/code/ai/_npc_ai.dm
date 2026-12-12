/datum/ai_controller/npc
	ai_movement = /datum/ai_movement/basic_avoidance // /datum/ai_movement/jps
	movement_delay = 0.8 SECONDS

	ai_traits = parent_type::ai_traits | RUN_WHILE_UNWATCHED

	behavior_tree_json = "modular_darkpack/modules/human_npcs/code/ai/npc.bt.json"
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
		BB_TARGET_MINIMUM_STAT = SOFT_CRIT,
		BB_FLEE_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
		BB_ITEMS_BLACKLISTED = list(),
		BB_HUMAN_ATTRIBUTE_AGGRESSION = 10,
		BB_HUMAN_ATTRIBUTE_CONFIDENCE = 50,
		BB_HUMAN_ATTRIBUTE_ENERGY = 50,
		BB_HUMAN_ATTRIBUTE_RESPONSIBILITY = 50,
	)

	COOLDOWN_DECLARE(car_dodge)

/datum/ai_controller/npc/PossessPawn(atom/new_pawn)
	if(!isliving(new_pawn))
		return AI_CONTROLLER_INCOMPATIBLE
	RegisterSignal(new_pawn, COMSIG_MOB_MOVESPEED_UPDATED, PROC_REF(update_movespeed))

	var/mob/living/living_pawn = new_pawn
	movement_delay = living_pawn.cached_multiplicative_slowdown

	RegisterSignal(new_pawn, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_attacked))
	RegisterSignal(new_pawn, COMSIG_LIVING_START_PULL, PROC_REF(on_startpulling))
	RegisterSignals(new_pawn, list(COMSIG_LIVING_TRY_SYRINGE_INJECT, COMSIG_LIVING_TRY_SYRINGE_WITHDRAW), PROC_REF(on_try_syringe))
	RegisterSignal(new_pawn, COMSIG_CARBON_CUFF_ATTEMPTED, PROC_REF(on_attempt_cuff))
	// Annoy the NPC when pushed around
	RegisterSignal(new_pawn, COMSIG_LIVING_MOB_BUMPED, PROC_REF(handle_bumped))
	// Be annoyed if helped
	RegisterSignal(new_pawn, COMSIG_CARBON_HELP_ACT, PROC_REF(handle_helped))

	RegisterSignal(new_pawn, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))

	RegisterSignal(new_pawn, COMSIG_CAR_NEAR_IMPACT, PROC_REF(car_near_impact))

	RegisterSignal(new_pawn, COMSIG_LIVING_DEATH, PROC_REF(on_death))

	return ..() //Run parent at end

/datum/ai_controller/npc/UnpossessPawn(destroy)
	UnregisterSignal(pawn, list(
		COMSIG_MOB_MOVESPEED_UPDATED,
		COMSIG_ATOM_WAS_ATTACKED,
		COMSIG_LIVING_START_PULL,
		COMSIG_LIVING_TRY_SYRINGE_INJECT,
		COMSIG_LIVING_TRY_SYRINGE_WITHDRAW,
		COMSIG_CARBON_CUFF_ATTEMPTED,
		COMSIG_LIVING_MOB_BUMPED,
		COMSIG_CARBON_HELP_ACT,
		COMSIG_CAR_NEAR_IMPACT,
		COMSIG_LIVING_DEATH,
	))

	return ..() //Run parent at end

/datum/ai_controller/npc/proc/update_movespeed(mob/living/pawn)
	SIGNAL_HANDLER
	movement_delay = pawn.cached_multiplicative_slowdown

/datum/ai_controller/npc/on_stat_changed(mob/living/source, new_stat)
	. = ..()
	update_able_to_run()

/datum/ai_controller/npc/setup_able_to_run()
	. = ..()
	RegisterSignal(pawn, COMSIG_MOB_INCAPACITATE_CHANGED, PROC_REF(update_able_to_run))

/datum/ai_controller/npc/clear_able_to_run()
	UnregisterSignal(pawn, list(COMSIG_MOB_INCAPACITATE_CHANGED, COMSIG_MOB_STATCHANGE))
	return ..()

/datum/ai_controller/npc/get_able_to_run()
	var/mob/living/living_pawn = pawn

	if(INCAPACITATED_IGNORING(living_pawn, INCAPABLE_RESTRAINTS|INCAPABLE_STASIS|INCAPABLE_GRAB))
		return AI_UNABLE_TO_RUN
	return ..()

///Reactive events to being hit
/datum/ai_controller/npc/proc/retaliate(mob/living/living_mob, rep_loss = 25)
	// just to be safe
	if(QDELETED(living_mob))
		return

	if(rep_loss)
		change_npc_reputation(living_mob, -rep_loss)

/datum/ai_controller/npc/proc/react_annoyed(mob/living/annoyer, rep_loss = 5)
	if(!able_to_run)
		return

	if(rep_loss)
		change_npc_reputation(annoyer, -rep_loss)
	set_blackboard_key(BB_LAST_ANNOYED, world.time)
	set_blackboard_key(BB_CURRENT_ANNOYER, annoyer)

/datum/ai_controller/npc/proc/on_attacked(datum/source, mob/attacker, attack_flags)
	SIGNAL_HANDLER

	if(attack_flags & ATTACKER_DAMAGING_ATTACK)
		set_blackboard_key(BB_LAST_ATTACKER, attacker)
		alert_crime_bystanders(CRIME_BATTERY, pawn, attacker)
		if((get_npc_reputation(attacker) < 100) && prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
			retaliate(attacker)
	else
		if((get_npc_reputation(attacker) < 75) && prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
			retaliate(attacker)

/datum/ai_controller/npc/proc/on_startpulling(datum/source, atom/movable/puller, state, force)
	SIGNAL_HANDLER
	var/mob/living/living_pawn = pawn
	if(get_npc_reputation(living_pawn.pulledby) >= 75)
		return

	if(!living_pawn.incapacitated && prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 0.75)) // nuh uh you don't pull me!
		retaliate(living_pawn.pulledby)
		return TRUE
	else
		react_annoyed(living_pawn.pulledby)
		return TRUE

/datum/ai_controller/npc/proc/on_try_syringe(datum/source, mob/user)
	SIGNAL_HANDLER
	if(get_npc_reputation(user) >= 100)
		return
	if(prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
		retaliate(user)
	else
		react_annoyed(user)

/datum/ai_controller/npc/proc/on_attempt_cuff(datum/source, mob/user)
	SIGNAL_HANDLER
	if(get_npc_reputation(user) >= 100)
		return
	if(prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
		retaliate(user)
	else
		react_annoyed(user)

/datum/ai_controller/npc/proc/handle_bumped(mob/living/carbon/human/npc/source, mob/living/bumping)
	SIGNAL_HANDLER

	if(get_npc_reputation(bumping) >= 75)
		return

	if (bumping.can_mobswap_with(source) && prob(25))
		return

	react_annoyed(bumping, 0)

/datum/ai_controller/npc/proc/handle_helped(mob/living/carbon/human/npc/source, mob/living/helper)
	SIGNAL_HANDLER

	if(get_npc_reputation(helper) >= 75)
		return

	react_annoyed(helper)


/datum/ai_controller/npc/proc/on_examine(atom/movable/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/user_reputation = get_npc_reputation(user)
	if(!isnull(user_reputation) && (user != source) && isliving(user))
		var/opinion_string
		switch(user_reputation)
			if(-INFINITY to NPC_REPUTATION_LEVEL_TERRIBLE)
				opinion_string = "horrible"
			if(NPC_REPUTATION_LEVEL_TERRIBLE to NPC_REPUTATION_LEVEL_BAD-1)
				opinion_string = "terrible"
			if(NPC_REPUTATION_LEVEL_BAD to NPC_REPUTATION_LEVEL_NORMAL-1)
				opinion_string = "bad"
			if(NPC_REPUTATION_LEVEL_NORMAL to NPC_REPUTATION_LEVEL_GOOD-1)
				opinion_string = "normal"
			if(NPC_REPUTATION_LEVEL_GOOD to NPC_REPUTATION_LEVEL_GREAT-1)
				opinion_string = "good"
			if(NPC_REPUTATION_LEVEL_GREAT to INFINITY)
				opinion_string = "great"
		examine_list += span_notice("They think you're [EXAMINE_HINT("[opinion_string]")].")


/datum/ai_controller/proc/get_npc_attribute(target_key)
	if(target_key in blackboard)
		return clamp(blackboard[target_key], 0, 100)
	return 50 // Average.

/datum/ai_controller/proc/get_npc_reputation(mob/living/target, target_key = BB_HUMAN_ASSOC_ATTRIBUTE_REPUTATION)
	if(target == pawn)
		return 100 // Thats me..

	if(!istype(target))
		return NPC_STARTING_REPUTATION

	. = 0

	var/atom/movable/movable_pawn = astype(pawn)
	if(movable_pawn?.faction_check_atom(target))
		. += 25

	var/mob/living/carbon/human/human_target = astype(target)
	// Im quite fond of the goverment...
	if(human_target && (get_npc_attribute(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY) > NPC_RESPONSIBILITY_CRIMINAL))
		if(human_target.wear_id && istype(human_target.wear_id, /obj/item/card/police))
			. += 25
		if(ismundane(pawn) && human_target.wear_id && istype(human_target.wear_id, /obj/item/card/clinic))
			. += 25

	var/highest_social_attribute = target.st_get_stat(STAT_CHARISMA)
	if(target.st_get_stat(STAT_MANIPULATION) > highest_social_attribute)
		highest_social_attribute = target.st_get_stat(STAT_MANIPULATION)
	if(target.st_get_stat(STAT_APPEARANCE) > highest_social_attribute)
		highest_social_attribute = target.st_get_stat(STAT_APPEARANCE)
	if(highest_social_attribute)
		. += highest_social_attribute * 5

	var/social_ability = blackboard_key_exists(BB_FAVORED_SOCIAL_ABILITY) ? target.st_get_stat(BB_FAVORED_SOCIAL_ABILITY) : target.st_get_stat(STAT_EXPRESSION)
	if(social_ability)
		. += social_ability * 5

	if(target_key in blackboard)
		. += blackboard[target_key][target]
	else
		. += NPC_STARTING_REPUTATION // Average. Because we have no other opinion yet.

	. = clamp(., 0, 100)

/datum/ai_controller/proc/change_npc_reputation(mob/living/target, reputation_change, target_key = BB_HUMAN_ASSOC_ATTRIBUTE_REPUTATION)
	if(target == pawn)
		return // Thats me..

	if(!(target_key in blackboard))
		set_blackboard_key_assoc_lazylist(target_key, target, NPC_STARTING_REPUTATION + reputation_change)
		return

	add_blackboard_key_assoc_lazylist(target_key, target, reputation_change)


/datum/ai_controller/npc/proc/car_near_impact(atom/source, atom/car)
	SIGNAL_HANDLER

	set_blackboard_key(BB_INCOMING_CAR, car) // Causes them to dodge via a behavoir node. Could maybe swap to a direct planning but i forgot the proc.

/datum/ai_controller/npc/proc/on_death(mob/living/target, gibbed)
	SIGNAL_HANDLER

	if(!blackboard_key_exists(BB_LAST_ATTACKER))
		return

	var/mob/living/last_attacker = blackboard[BB_LAST_ATTACKER]
	if (!last_attacker || (get_dist(pawn, last_attacker) >= 10))
		return

	if(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) >= 75) // Im lowkey evil. Players and cops dont care if i bite it..
		return

	punish_killer(last_attacker)


/datum/ai_controller/npc/proc/punish_killer(mob/living/carbon/human/killer)
	if(!istype(killer))
		return

	SEND_SIGNAL(killer, COMSIG_PATH_HIT, -1, 0, FALSE, 8)
	killer.killed_count += 1
	if(!killer.warrant && !killer.ignores_warrant)
		if(killer.killed_count >= 5)
			killer.warrant = TRUE
			SEND_SOUND(killer, sound('modular_darkpack/modules/deprecated/sounds/suspect.ogg', volume = 75))
			to_chat(killer, span_userdanger("<b>POLICE ASSAULT IN PROGRESS</b>"))
		else
			SEND_SOUND(killer, sound('modular_darkpack/modules/deprecated/sounds/sus.ogg', volume = 75))
			to_chat(killer, span_userdanger("<b>SUSPICIOUS ACTION (murder)</b>"))
