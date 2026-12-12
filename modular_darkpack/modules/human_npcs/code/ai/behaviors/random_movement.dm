/datum/bt_node/ai_behavior/find_npcbeacon
	/// Blackboard key to store the found landmark.
	var/target_key = BB_TRAVEL_DESTINATION
	var/stale_target_key = BB_STALE_PATROL_BEACONS

// Not the SAME as old behavoir, since it can pick any node rather then only ones on the same axis.
/datum/bt_node/ai_behavior/find_npcbeacon/perform(seconds_per_tick, datum/ai_controller/controller)
	/*
	if(controller.blackboard[target_key])
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	*/
	if(!prob(controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_ENERGY)))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/list/past_destinations = controller.blackboard[stale_target_key]

	var/list/possible_destinations = list()
	if(!GLOB.npc_beacons["[controller.pawn.z]"])
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	for(var/obj/effect/landmark/npcbeacon/random_destination in GLOB.npc_beacons["[controller.pawn.z]"])
		if(random_destination == controller.blackboard[target_key])
			continue
		if(random_destination in past_destinations)
			continue
		possible_destinations += random_destination

	if(!length(possible_destinations))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/obj/effect/landmark/destination_marker = pick(possible_destinations)
	if(isnull(destination_marker))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(length(past_destinations) >= 5 || length(past_destinations) >= length(GLOB.npc_beacons["[controller.pawn.z]"]))
		controller.remove_from_blackboard_lazylist_key(stale_target_key, past_destinations[1])
	controller.insert_blackboard_key_lazylist(stale_target_key, destination_marker)

	controller.set_blackboard_key(target_key, destination_marker)
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED
