/datum/ai_controller/npc/shovelhead
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
		BB_TARGET_MINIMUM_STAT = SOFT_CRIT,
		BB_FLEE_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
		BB_ITEMS_BLACKLISTED = list(),
		BB_TARGETING_USE_HOSTILE = TRUE, // Only real change here.
	)
