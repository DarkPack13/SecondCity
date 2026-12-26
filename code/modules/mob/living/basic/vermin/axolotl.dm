/mob/living/basic/axolotl
	name = "axolotl"
	desc = "Quite the colorful amphibian!"
	icon = 'modular_darkpack/master_files/icons/mobs/simple/animals.dmi' // DARKPACK EDIT ADD - ICON SOURCE CHANGE
	icon_state = "axolotl"
	icon_living = "axolotl"
	icon_dead = "axolotl_dead"
	maxHealth = 10
	health = 10
	attack_verb_continuous = "nibbles" //their teeth are just for gripping food, not used for self defense nor even chewing
	attack_verb_simple = "nibble"
	butcher_results = list(/obj/item/food/nugget = 1)
	density = FALSE
	pass_flags = PASSTABLE | PASSGRILLE | PASSMOB
	mob_size = MOB_SIZE_TINY
	mob_biotypes = MOB_ORGANIC|MOB_BEAST|MOB_AQUATIC
	gold_core_spawnable = FRIENDLY_SPAWN
	var/icon_prefix = "axolotl" // DARKPACK EDIT ADD - Variants

	response_help_continuous = "pets"
	response_help_simple = "pet"
	response_disarm_continuous = "gently pushes aside"
	response_disarm_simple = "gently push aside"
	response_harm_continuous = "splats"
	response_harm_simple = "splat"

	held_w_class = WEIGHT_CLASS_TINY
	held_lh = 'modular_darkpack/master_files/icons/mobs/simple/animals_held_lh.dmi' // DARKPACK EDIT CHANGE - Held Icon
	held_rh = 'modular_darkpack/master_files/icons/mobs/simple/animals_held_rh.dmi' // DARKPACK EDIT CHANGE - Held Icon
	worn_slot_flags = ITEM_SLOT_HEAD
	head_icon = 'modular_darkpack/master_files/icons/mobs/simple/animals_head.dmi' // DARKPACK EDIT CHANGE - ICON SOURCE CHANGE

	ai_controller = /datum/ai_controller/basic_controller/axolotl
	feral_whispers_difficulty = 8 // DARKPACK EDIT ADD - Animalism Rework

/mob/living/basic/axolotl/Initialize(mapload)
	. = ..()
	add_traits(list(TRAIT_NODROWN, TRAIT_SWIMMER, TRAIT_VENTCRAWLER_ALWAYS), INNATE_TRAIT)
	AddElement(/datum/element/swabable, CELL_LINE_TABLE_AXOLOTL, CELL_VIRUS_TABLE_GENERIC_MOB, 1, 5)
	AddElement(/datum/element/can_be_held)
	AddElement(/datum/element/animal_variety, icon_prefix, pick("pink", "black"), TRUE) // DARKPACK EDIT ADD - Variants

/datum/ai_controller/basic_controller/axolotl
	behavior_tree_json = "code/modules/mob/living/basic/vermin/axolotl.bt.json"
	ai_traits = PASSIVE_AI_FLAGS
	ai_movement = /datum/ai_movement/basic_avoidance
