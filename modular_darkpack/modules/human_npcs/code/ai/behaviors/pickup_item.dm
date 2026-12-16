// Pickup that can.

/// Base equip behavior; handles blacklist updates and key cleanup on finish
/datum/bt_node/ai_behavior/human_equip
	var/target_key

/datum/bt_node/ai_behavior/human_equip/finish_action(datum/ai_controller/controller, success)
	. = ..()
	if(!success) // Don't try to pick this item up again
		controller.set_blackboard_key_assoc(BB_ITEMS_BLACKLISTED, controller.blackboard[target_key], TRUE)
	controller.clear_blackboard_key(BB_ITEM_PICKUP_TARGET)

/// Equip a weapon off the ground
/datum/bt_node/ai_behavior/human_equip/ground_or_self

/datum/bt_node/ai_behavior/human_equip/ground_or_self/setup(datum/ai_controller/controller)
	var/obj/item/target = controller.blackboard[target_key]
	return !QDELETED(target)

/datum/bt_node/ai_behavior/human_equip/ground_or_self/perform(seconds_per_tick, datum/ai_controller/controller)
	var/async_flags = handle_async()
	if(async_flags)
		return async_flags

	// Someone may have picked it up while we walked over, don't yank it out of their inventory.
	var/obj/item/target = controller.blackboard[target_key]
	if(QDELETED(target) || !(isturf(target.loc) || (controller.pawn && (controller.pawn in get_nested_locs(target)))))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	return start_async()

/datum/bt_node/ai_behavior/human_equip/ground_or_self/perform_async(datum/ai_controller/controller)
	var/result = equip_item(controller)
	if(!async_still_valid())
		return
	finish_async(result ? AI_BEHAVIOR_SUCCEEDED : AI_BEHAVIOR_FAILED)

/// Shared item equip proc
/datum/bt_node/ai_behavior/human_equip/proc/equip_item(datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	var/obj/item/target = controller.blackboard[BB_ITEM_PICKUP_TARGET]
	var/best_force = controller.blackboard[BB_BEST_WEAPON_STATS]

	if(!isturf(living_pawn.loc))
		return FALSE
	if(!target)
		return FALSE
	if(target.anchored)
		return FALSE

	var/our_force = target.rough_combat_value(living_pawn)
	if(our_force > best_force) // better weapon
		living_pawn.drop_all_held_items()
		living_pawn.put_in_hands(target)
		controller.set_blackboard_key(BB_BEST_WEAPON_STATS, our_force)
		return TRUE

	if(living_pawn.put_in_hands(target))
		if(target != living_pawn.get_active_held_item())
			living_pawn.swap_hand(living_pawn.get_held_index_of_item(target))
		return TRUE

	if(target.equip_to_best_slot(living_pawn))
		return TRUE

	return FALSE
