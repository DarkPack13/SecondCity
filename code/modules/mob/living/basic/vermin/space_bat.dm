/mob/living/basic/bat
	name = "Space Bat"
	desc = "A rare breed of bat which roosts in spaceships, probably not vampiric."
	icon = 'modular_darkpack/master_files/icons/mobs/simple/animals.dmi' // DARKPACK EDIT ADD - Icon Source Change
	icon_state = "bat_ground" // DARKPACK EDIT ADD - Icon Name Change
	icon_living = "bat_ground" // DARKPACK EDIT ADD - Icon Name Change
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
	//AddElement(/datum/element/simple_flying)
	AddElement(/datum/element/ai_retaliate)
	add_traits(list(TRAIT_SPACEWALK, TRAIT_VENTCRAWLER_ALWAYS, TRAIT_NO_MIRROR_REFLECTION), INNATE_TRAIT)
	add_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT) // DARKPACK EDIT ADD - Flying
	//____register_verb_argupdate_icon(UPDATE_ICON)
	icon_state = "bat" // DARKPACK EDIT ADD - Flying
	GRANT_ACTION(/datum/action/innate/togglecorvidflight) // DARKPACK EDIT ADD - Flying

///Controller for space bats, has nothing unique, just retaliation.
/datum/ai_controller/basic_controller/space_bat
	behavior_tree_json = "code/modules/mob/living/basic/vermin/space_bat.bt.json"
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
	)

	ai_traits = PASSIVE_AI_FLAGS
	ai_movement = /datum/ai_movement/basic_avoidance

// DARKPACK EDIT START
/mob/living/basic/corvid/update_icon_state()
	. = ..()
	if(HAS_TRAIT(src, TRAIT_MOVE_FLYING))
		icon_state = "bat"

/datum/action/innate/togglecorvidflight // this action handles corvid forms toggle their flight, and swaps their sprite to be of the relevant type.
	name = "Toggle Flight"
	desc = "Unfurl or withdraw your wings, toggling your ability to fly"
	check_flags = AB_CHECK_CONSCIOUS|AB_CHECK_IMMOBILE
	button_icon = 'modular_darkpack/master_files/icons/hud/actions.dmi'
	button_icon_state = "fly"

/datum/action/innate/togglecorvidflight/Trigger(mob/clicker, trigger_flags)
	. = ..()
	if(!.)
		return

	var/mob/living/basic/bat/bat = owner
	if(!istype(bat))
		return
	if (HAS_TRAIT(bat, TRAIT_MOVE_FLYING))
		to_chat(bat, span_notice("You settle gently back onto the ground..."))
		// sadly, "is flying animal" does not give us flying traits when life() is called, only during VV or upon Init. We're doing this the hard way.
		// the corax sprites already animate up-and-down bobbing, no need to float
		bat.remove_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)
		// we set this while we wait for the icons to update, otherwise there is latency
		bat.icon_state = "bat_ground" // DARKPACK EDIT ADD - Flying
	else
		to_chat(bat, span_notice("You beat your wings and begin to hover gently above the ground..."))
		bat.add_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)
		bat.icon_state = "bat" // DARKPACK EDIT ADD - Flying
// DARKPACK EDIT END
