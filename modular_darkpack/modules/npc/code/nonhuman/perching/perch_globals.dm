GLOBAL_LIST_INIT(perching_offsets, list(
	/mob/living/basic/bat = list(
		/datum/species/human/shifter/feral = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(4, -1, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-5, -4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(9, 1, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-9, 1, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(5, -4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(5, -4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST = list(5, -4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST = list(5, -4, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		/datum/species/human/shifter/war = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(0, 20, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(6, 20, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(0, 21, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(0, 21, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(-1, 7, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-1, 7, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(-1, 7, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-1, 7, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		/datum/species/human/shifter/dire = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(0, 20, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(6, 20, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(0, 21, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(0, 21, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(-6, -8, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-6, -8, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST = list(-6, -8, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST = list(-6, -8, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		PERCH_ON_HUMANOID = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(0, 0, MOB_BELOW_PIGGYBACK_LAYER),
					TEXT_EAST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(-9, -10, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-9, -10, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(-9, -10, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-9, -10, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
	),
))
