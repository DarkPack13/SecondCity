/datum/ai_controller/npc/stand_still

/datum/ai_controller/npc/stand_still/New(atom/new_pawn)
	. = ..()
	set_blackboard_key(BB_CURRENT_HOME, get_turf(new_pawn))
