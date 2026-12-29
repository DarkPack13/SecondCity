/// Global list for perching offset modifiers applied to perched mobs — X, Y, below/above perch ///
GLOBAL_LIST_INIT(perching_offsets, list(
// Bat Offsets
	/mob/living/basic/bat = list(
		/datum/species/human/shifter/feral = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(4, 4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-4, -3, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(8, 1, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-9, 1, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(13, -4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(5, -4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST = list(12, -5, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST = list(5, -5, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		/datum/species/human/shifter/war = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(0, 20, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(2, 20, MOB_BELOW_PIGGYBACK_LAYER),
					TEXT_EAST =  list(0, 21, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(0, 21, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(-2, 3, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-10, 3, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(-4, 3, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-11, 3, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		/datum/species/human/shifter/dire = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(5, 6, MOB_ABOVE_PIGGYBACK_LAYER), // FIX THIS
					TEXT_SOUTH = list(-3, -4, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(11, 6, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-12, 6, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(-6, 2, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-14, 2, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST = list(-7, 2, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST = list(-15, 2, MOB_ABOVE_PIGGYBACK_LAYER),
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
					TEXT_NORTH = list(6, -6, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-4, -5, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(3, -1, MOB_BELOW_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-4, -1, MOB_BELOW_PIGGYBACK_LAYER),
			),
		),
	),

// Corax Offsets (technically all feral forms but functionally just Corax unless another Fera can perch)
/datum/species/human/shifter/feral = list(
		/datum/species/human/shifter/feral = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(0, 18, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(0, 14, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(-2, 16, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(2, 16, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(9, 12, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(9, 12, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST = list(9, 12, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST = list(8, 12, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		/datum/species/human/shifter/war = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(8, 35, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-5, 36, MOB_BELOW_PIGGYBACK_LAYER),
					TEXT_EAST =  list(1, 35, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(4, 35, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(-10, 23, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(-10, 23, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(-10, 23, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-10, 23, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		/datum/species/human/shifter/dire = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(1, 19, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(1, 7, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(32, 24, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(-32, 24, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(20, 21, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(20, 21, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST = list(20, 21, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST = list(20, 21, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
		PERCH_ON_HUMANOID = list(
			PERCH_ON_STANDING = list(
					TEXT_NORTH = list(-4, 18, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(4, 18, MOB_BELOW_PIGGYBACK_LAYER),
					TEXT_EAST =  list(-5, 17, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(5, 17, MOB_ABOVE_PIGGYBACK_LAYER),
			),
			PERCH_ON_RESTING = list(
					TEXT_NORTH = list(1, 14, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_SOUTH = list(1, 14, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_EAST =  list(-2, 17, MOB_ABOVE_PIGGYBACK_LAYER),
					TEXT_WEST =  list(2, 17, MOB_ABOVE_PIGGYBACK_LAYER),
			),
		),
	),
))
