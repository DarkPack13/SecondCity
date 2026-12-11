/datum/bt_node/ai_behavior/dodge_car
	time_between_perform = 5 SECONDS
	/// key for the car to dodge away from
	var/car_key = BB_INCOMING_CAR


/datum/bt_node/ai_behavior/dodge_car/perform(seconds_per_tick, datum/ai_controller/controller)
	if(!controller.blackboard_key_exists(car_key))
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED
	var/obj/darkpack_car/car = astype(controller.blackboard[car_key])
	if(!car)
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED

	var/mob/living/pawn = controller.pawn
	if(!istype(pawn))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/angle = car.speed < 0 ? REVERSE_ANGLE(car.movement_vector) : car.movement_vector
	var/list/dodge_direction = list(
		SIMPLIFY_DEGREES(angle + 45),
		SIMPLIFY_DEGREES(angle - 45),
		SIMPLIFY_DEGREES(angle + 90),
		SIMPLIFY_DEGREES(angle - 90),
	)
	for(var/dir_angle in dodge_direction)
		if(get_step(pawn, angle2dir(dir_angle)).density)
			dodge_direction.Remove(dir_angle)
	if(!length(dodge_direction))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	step(pawn, angle2dir(pick(dodge_direction)), pawn.cached_multiplicative_slowdown)
	if(prob(50))
		var/mob/living/carbon/human/npc/npc_pawn = astype(pawn)
		if(npc_pawn)
			npc_pawn.realistic_say(npc_pawn.socialrole.get_phrase("car_dodged_phrases"))

	controller.clear_blackboard_key(car_key)
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED
