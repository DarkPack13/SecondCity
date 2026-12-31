/datum/bt_node/ai_behavior/acquire_target/npc_flee_target
	target_key = BB_CURRENT_FLEE_TARGET
	target_source = /datum/target_source/oview_typed/npc_fire
	targeting_strategy = /datum/targeting_strategy/find_flee_target
	time_between_perform = 1 SECONDS
	target_loss_distance = 0

/datum/target_source/oview_typed/npc_fire/New()
	. = ..()
	typecache = typecacheof(list(/mob/living/carbon/human, /obj/effect/abstract/turf_fire))

/datum/target_source/oview_typed/npc_fire/collect_candidates(mob/living/pawn, datum/ai_controller/controller, range)
	if(!SSturf_fire.fire_counts_by_z[pawn.z])
		return list()
	return ..()

/datum/targeting_strategy/find_flee_target

/datum/targeting_strategy/find_flee_target/is_valid_target(mob/living/living_mob, atom/target, vision_range, datum/ai_controller/controller = null)
	if(!controller || !..() || target.z != living_mob.z)
		return FALSE

	if(!istype(target, /obj/effect/abstract/turf_fire) && !astype(target, /mob/living/carbon/human)?.on_fire)
		return FALSE

	return !prob(controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_CONFIDENCE))

/datum/bt_node/ai_behavior/move_to_target/npc_flee
	target_key = BB_FLEE_LOCATION
	required_dist = 0

/datum/bt_node/ai_behavior/move_to_target/npc_flee/finish_action(datum/ai_controller/controller, succeeded)
	. = ..()
	controller.clear_blackboard_key(target_key)
