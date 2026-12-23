/mob/living/basic/bat
	name = "Space Bat"
	desc = "A rare breed of bat which roosts in spaceships, probably not vampiric."
	icon = 'modular_darkpack/master_files/icons/mobs/simple/animals.dmi' // DARKPACK EDIT ADD - ICON SOURCE CHANGE
	icon_state = "bat_walking" // DARKPACK EDIT ADD - ICON NAME CHANGE
	icon_living = "bat_walking" // DARKPACK EDIT ADD - ICON NAME CHANGE
	icon_dead = "bat_dead"
	icon_gib = "bat_dead"

	maxHealth = 15
	health = 15
	melee_damage_lower = 5
	melee_damage_upper = 6

	response_help_continuous = "brushes aside"
	response_help_simple = "brush aside"
	response_disarm_continuous = "flails at"
	response_disarm_simple = "flail at"
	attack_verb_continuous = "bites"
	attack_verb_simple = "bite"
	verb_say = "squeaks"

	faction = list(FACTION_HOSTILE)
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	butcher_results = list(/obj/item/food/meat/slab = 1)
	pass_flags = PASSTABLE

	attack_sound = 'sound/items/weapons/bite.ogg'
	attack_vis_effect = ATTACK_EFFECT_BITE
	environment_smash = ENVIRONMENT_SMASH_NONE
	mob_size = MOB_SIZE_TINY
	obj_damage = 0
	unsuitable_atmos_damage = 0

	ai_controller = /datum/ai_controller/basic_controller/space_bat

/mob/living/basic/bat/Initialize(mapload)
	. = ..()
	//AddElement(/datum/element/simple_flying) // DARKPACK EDIT REMOVE - FLYING
	AddElement(/datum/element/ai_retaliate)
	add_traits(list(TRAIT_SPACEWALK, TRAIT_VENTCRAWLER_ALWAYS, TRAIT_NO_MIRROR_REFLECTION), INNATE_TRAIT)
	add_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT) // DARKPACK EDIT ADD - FLYING
	icon_state = "bat" // DARKPACK EDIT ADD - FLYING
	GRANT_ACTION(/datum/action/innate/toggleflight) // DARKPACK EDIT ADD - FLYING
	ADD_TRAIT(src, TRAIT_CAN_MOUNT_HUMANS, INNATE_TRAIT) // DARKPACK EDIT ADD - PERCHING

///Controller for space bats, has nothing unique, just retaliation.
/datum/ai_controller/basic_controller/space_bat
	behavior_tree_json = "code/modules/mob/living/basic/vermin/space_bat.bt.json"
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
	)

	ai_traits = PASSIVE_AI_FLAGS
	ai_movement = /datum/ai_movement/basic_avoidance

// DARKPACK EDIT ADD START - FLYING
/mob/living/basic/bat/update_icon_state()
	. = ..()
	if(stat == DEAD)
		return
	if(HAS_TRAIT(src, TRAIT_MOVE_FLYING))
		icon_state = "bat"
	else if(HAS_TRAIT(src, TRAIT_PARROT_PERCHED))
		icon_state = "bat_perched"
	else
		icon_state = "bat_walking"

/datum/action/innate/toggleflight
	name = "Toggle Flight"
	desc = "Unfurl or withdraw your wings, toggling your ability to fly"
	check_flags = AB_CHECK_CONSCIOUS|AB_CHECK_IMMOBILE
	button_icon = 'modular_darkpack/master_files/icons/hud/actions.dmi'
	button_icon_state = "fly"

/datum/action/innate/toggleflight/Trigger(mob/clicker, trigger_flags)
	. = ..()
	if(!.)
		return

	var/mob/living/basic/bat/bat = owner
	if(!istype(bat))
		return
	if (HAS_TRAIT(bat, TRAIT_MOVE_FLYING))
		to_chat(bat, span_notice("You settle gently back onto the ground..."))
		bat.remove_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)
	else
		to_chat(bat, span_notice("You beat your wings and begin to hover gently above the ground..."))
		bat.add_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)
	bat.update_icon_state(UPDATE_ICON)
// DARKPACK EDIT ADD END - FLYING

// DARKPACK EDIT ADD START - PERCHING
/mob/living/basic/bat/mouse_drop_dragged(atom/over, mob/user, src_location, over_location, params)
	. = ..()
	//if(!perch(over))
	//	balloon_alert(user, "not a perching spot!")

/* /datum/component/riding/creature/bat
	other_unbuckle = CAN_DISARM_UNBUCKLE | CAN_FORCE_UNBUCKLE

/datum/component/riding/creature/bat/get_rider_offsets_and_layers(pass_index, mob/offsetter)
	return list(
		TEXT_NORTH = list(0, 0),
		TEXT_SOUTH = list(0, 0),
		TEXT_EAST =  list(0, 0),
		TEXT_WEST =  list(0, 0),
	)

/datum/component/riding/creature/bat/get_parent_offsets_and_layers(pass_index, mob/offsetter)
	return list(
		TEXT_NORTH = list(0, 0, MOB_BELOW_PIGGYBACK_LAYER),
		TEXT_SOUTH = list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
		TEXT_EAST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
		TEXT_WEST =  list(0, 0, MOB_ABOVE_PIGGYBACK_LAYER),
	)*/
// DARKPACK EDIT ADD END - PERCHING
