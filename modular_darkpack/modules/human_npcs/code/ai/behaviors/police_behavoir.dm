/datum/bt_node/ai_behavior/acquire_target/find_criminals
	target_key = BB_CURRENT_TARGET
	targeting_strategy = /datum/targeting_strategy/find_criminals
	time_between_perform = 1 SECONDS


/datum/targeting_strategy/find_criminals

/datum/targeting_strategy/find_criminals/is_valid_target(mob/living/living_mob, atom/target, vision_range, datum/ai_controller/controller = null)
	. = ..()
	if(!.)
		return FALSE

	if(isnull(controller))
		return FALSE

	if(!prob(controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY)))
		return FALSE

	var/mob/living/carbon/human/human_target = astype(target)
	if(!human_target)
		return FALSE

	if(human_target.warrant)
		return TRUE

	return FALSE
