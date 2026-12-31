/mob/living/basic/corvid
	name = "corvid"
	desc = "Caw."
	abstract_type = /mob/living/basic/corvid
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	icon_state = "black"
	icon_living = "black"
	icon_dead = "black"
	icon = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/corax_forms/corvid.dmi'
	density = FALSE
	butcher_results = list(/obj/item/food/meat/slab/chicken = 1)
	response_help_continuous = "pets"
	response_help_simple = "pet"
	response_disarm_continuous = "gently pushes aside"
	response_disarm_simple = "gently push aside"
	response_harm_continuous = "pecks"
	response_harm_simple = "peck"
	mobility_flags = MOBILITY_FLAGS_REST_CAPABLE_DEFAULT
	attack_verb_continuous = "pecks"
	attack_verb_simple = "peck"
	friendly_verb_continuous = "headbutts"
	friendly_verb_simple = "headbutt"
	verb_say = "caws"
	verb_exclaim = "squawks"
	verb_yell = "shrieks"
	speak_emote = list("caws")
	health = 20
	maxHealth = 20
	pass_flags = PASSTABLE | PASSMOB
	mob_size = MOB_SIZE_SMALL
	mob_biotypes = MOB_ORGANIC|MOB_BEAST
	gold_core_spawnable = FRIENDLY_SPAWN
	basic_mob_flags = FLIP_ON_DEATH
	beckoning_sound = 'modular_darkpack/modules/ambience/sounds/nature/crow_caw_01.ogg'
	feral_whispers_difficulty = 8

	ai_controller = /datum/ai_controller/basic_controller/corvid

	var/sprite_color = "black"
	var/sprite_eye_color = "#FFFFFF"
	var/sprite_state
	var/mutable_appearance/emissive_overlay

/mob/living/basic/corvid/Initialize(mapload)
	. = ..()
	add_verb(src, /mob/living/proc/toggle_resting)
	GRANT_ACTION(/datum/action/innate/toggleflight)
	AddElement(/datum/element/ai_retaliate) // Birds dont forget
	AddElement(/datum/element/pet_bonus, "caw")
	AddElement(/datum/element/footstep, FOOTSTEP_MOB_CLAW)
	AddElementTrait(TRAIT_WADDLING, INNATE_TRAIT, /datum/element/waddling)
	AddElementTrait(TRAIT_CORVID_TONGUE, INNATE_TRAIT, /datum/element/corvid_tongue)
	ADD_TRAIT(src, TRAIT_SMALL_HANDS, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_CAN_MOUNT_HUMANS, INNATE_TRAIT)
	update_appearance(UPDATE_ICON)

	// For bird crime (theft).
	ai_controller.set_blackboard_key(BB_HOARD_LOCATION, get_turf(src))
	AddElement(/datum/element/dextrous, can_throw = TRUE, hands_count = 1)

/mob/living/basic/corvid/update_resting()
	. = ..()
	if(stat == DEAD)
		return
	update_appearance(UPDATE_ICON_STATE)

/mob/living/basic/corvid/update_icon_state()
	. = ..()
	if(stat == DEAD)
		sprite_state = ""
		return
	if(HAS_TRAIT(src, TRAIT_MOVE_FLYING))
		sprite_state = "_flying"
		icon_state = "[sprite_color]_flying"
	else if(HAS_TRAIT(src, TRAIT_PARROT_PERCHED))
		sprite_state = "_perching"
		icon_state = "[sprite_color]_perching"
	else if(resting)
		sprite_state = "_rest"
		icon_state = "[sprite_color]_rest"
	else
		sprite_state = ""
		icon_state = "[sprite_color]"
	update_appearance(UPDATE_OVERLAYS)

/mob/living/basic/corvid/update_overlays()
	. = ..()

	/*var/mutable_appearance/eyes_overlay = mutable_appearance(icon, "eyes[HAS_TRAIT(src, TRAIT_MOVE_FLYING) ? "_flying" : ""]", -EYES_LAYER, src)
	eyes_overlay.color = sprite_eye_color
	. += eyes_overlay*/

	var/mutable_appearance/emissive_overlay = emissive_appearance(icon, "eyes" + sprite_state, src, effect_type = EMISSIVE_SPECULAR)
	. += emissive_overlay

/datum/action/innate/toggleflight // this action handles corvid forms toggle their flight, and swaps their sprite to be of the relevant type.
	name = "Toggle Flight"
	desc = "Unfurl or withdraw your wings, toggling your ability to fly"
	check_flags = AB_CHECK_CONSCIOUS|AB_CHECK_IMMOBILE
	button_icon = 'modular_darkpack/master_files/icons/hud/actions.dmi'
	button_icon_state = "fly"

/datum/action/innate/toggleflight/Trigger(mob/clicker, trigger_flags)
	. = ..()
	if(!.)
		return

	var/mob/living/basic/corvid/corvid = owner
	if(!istype(corvid))
		return
	// Consider giving them instant do after for moving up and down z levels but require time to get into the air
	// if(!do_after(src, 0.5 SECONDS, timed_action_flags = IGNORE_USER_LOC_CHANGE))
	// 	return
	if (!(HAS_TRAIT(corvid, TRAIT_MOVE_FLYING)))
		to_chat(corvid, span_notice("You beat your wings and begin to hover gently above the ground..."))
		corvid.set_resting(FALSE, TRUE)
		// sadly, "is flying animal" does not give us flying traits when life() is called, only during VV or upon Init. We're doing this the hard way.
		// the corax sprites already animate up-and-down bobbing, no need to float
		corvid.add_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)
		corvid.remove_traits(list(TRAIT_WADDLING), INNATE_TRAIT)
		// we set this while we wait for the icons to update, otherwise there is latency
	else
		to_chat(corvid, span_notice("You settle gently back onto the ground..."))
		corvid.remove_traits(list(TRAIT_MOVE_FLYING, TRAIT_NO_FLOATING_ANIM), ACTION_TRAIT)
		corvid.AddElementTrait(TRAIT_WADDLING, INNATE_TRAIT, /datum/element/waddling)

	corvid.update_icon(UPDATE_ICON_STATE)

/mob/living/basic/corvid/mouse_drop_dragged(atom/over)
	if(!perch(over))
		return

/// Master proc which will determine the intent of OUR attacks on an object and summon the relevant procs accordingly.
/// This is pretty much meant for players, AI will use the task-specific procs instead.
/mob/living/basic/corvid/early_melee_attack(atom/target, list/modifiers, ignore_cooldown)
	. = ..()
	if(.)
		return

	if(iscarbon(target) && steal_from_mob(target))
		return BASIC_MOB_END_ATTACK_CHAIN_COOLDOWN

/mob/living/basic/corvid/put_in_hand(obj/item/target, hand_index, forced = FALSE, ignore_anim = TRUE, visuals_only = FALSE)
	if(..())
		visible_message(
			span_notice("[src] grabs [target]!"),
			span_notice("You grab [target]!"),
			span_hear("You hear the sounds of wings flapping furiously."),
		)
	return TRUE

/// Looks for an item that we can snatch and puts it in our claws. Returns TRUE if we picked it up, FALSE otherwise.
/mob/living/basic/corvid/proc/steal_from_mob(mob/living/carbon/victim)
	if(!isnull(get_active_held_item()))
		balloon_alert(src, "already holding something!")
		return FALSE

	for(var/obj/item/stealable in victim.get_held_items())
		if(stealable.w_class > WEIGHT_CLASS_SMALL)
			continue

		if(!victim.temporarilyRemoveItemFromInventory(stealable))
			continue

		dropItemToGround(stealable)
		visible_message(
			span_notice("[src] wrestles [stealable] out of [victim]'s hand!"),
			span_notice("You wrestles [stealable] out of [victim]'s hand!"),
			span_hear("You hear the sounds of wings flapping furiously."),
		)
		return TRUE

	return FALSE


/datum/emote/corvid
	mob_type_allowed_typecache = /mob/living/basic/corvid
	mob_type_blacklist_typecache = list()

/datum/emote/corvid/caw
	key = "caw"
	key_third_person = "caws"
	message = "caws!"
	emote_type = EMOTE_VISIBLE | EMOTE_AUDIBLE
	vary = TRUE
	sound = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/emotes/caw.ogg'


/datum/emote/living/laugh/get_sound(mob/living/user)
	if(istype(user,(/mob/living/basic/corvid)))
		return 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/corvids/corvid_cackling.ogg'
	return ..()

/datum/emote/living/scream/get_sound(mob/living/user)
	if(istype(user,(/mob/living/basic/corvid)))
		return 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/corvids/corvid_alarm.ogg'
	return ..()

/mob/living/basic/corvid/crow
	name = "crow"
	desc = "Unlike a raven, it has a fan shaped tail."
	icon = 'modular_darkpack/master_files/icons/mobs/simple/animals.dmi'
	icon_state = "crow"
	icon_living = "crow"
	icon_dead = "crow"
	sprite_color = "crow"

/mob/living/basic/corvid/update_overlays()
	. = ..()

	var/mutable_appearance/emissive_overlay = emissive_appearance(icon, "crow_eyes" + sprite_state, src, effect_type = EMISSIVE_SPECULAR)
	. += emissive_overlay


/mob/living/basic/corvid/raven
	name = "raven"
	desc = "Unlike a crow, it has a wedge shaped tail."
	verb_say = "gronks"
	verb_exclaim = "gronks"
	speak_emote = list("gronks")
