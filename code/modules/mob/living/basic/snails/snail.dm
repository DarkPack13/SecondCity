/mob/living/basic/snail
	name = "snail"
	desc = "Is petting this thing sanitary?"
	// DARKPACK EDIT CHANGE START - ICON CHANGES
	icon_state = "brown_snail" // NAME
	icon_living = "brown_snail" // NAME
	icon_dead = "snail_dead" // N/A - Handled Differently
	base_icon_state = "snail" // ADD
	//held_state = "snail" // REMOVE (they don't even have one...)
	head_icon = 'modular_darkpack/master_files/icons/mobs/simple/animals_head.dmi' // ICON SOURCE
	icon = 'modular_darkpack/master_files/icons/mobs/simple/animals.dmi' // ICON SOURCE
	var/snail_type = "snail"
	// DARKPACK EDIT CHANGE START - ICON CHANGES
	butcher_results = list(/obj/item/food/meat/slab/bugmeat = 1)
	mob_biotypes = MOB_ORGANIC
	density = FALSE
	mob_size = MOB_SIZE_TINY
	held_w_class = WEIGHT_CLASS_TINY
	pass_flags = PASSTABLE | PASSMOB
	health = 30
	maxHealth = 30
	speed = 6
	verb_say = "gurgles"
	verb_ask = "gurgles curiously"
	verb_exclaim = "gurgles loudly"
	verb_yell = "gurgles loudly"
	worn_slot_flags = ITEM_SLOT_HEAD
	gold_core_spawnable = FRIENDLY_SPAWN
	faction = list(FACTION_NEUTRAL, FACTION_MAINT_CREATURES)
	ai_controller = /datum/ai_controller/basic_controller/snail
	/// What do we turn into if effected by a regal rat?
	var/minion_path = /mob/living/basic/snail/angry
	/// Are we able to be held by a player?
	var/should_be_holdable = TRUE
	// DARKPACK EDIT ADD END - OVERLAYS - Shells are now overlays
	var/mutable_appearance/shelly
	var/shell_mode
	// DARKPACK EDIT ADD END - OVERLAYS - Shells are now overlays

/mob/living/basic/snail/Initialize(mapload)
	. = ..()
	var/static/list/loc_connections = list(COMSIG_ATOM_ENTERED = PROC_REF(on_entered))
	AddElement(/datum/element/connect_loc, loc_connections)
	var/static/list/eatable_food = list(
		/obj/item/food/grown,
		/obj/item/food/appleslice,
	)

	var/static/list/innate_actions = list(
		/datum/action/cooldown/mob_cooldown/shell_retreat = BB_SNAIL_RETREAT_ABILITY,
	)

	grant_actions_by_list(innate_actions)
	AddElement(/datum/element/ai_retaliate)
	ai_controller.set_blackboard_key(BB_BASIC_FOODS, typecacheof(eatable_food))
	AddElement(/datum/element/basic_eating, food_types = eatable_food)
	create_reagents(100, REAGENT_HOLDER_ALIVE)
	RegisterSignal(reagents, COMSIG_REAGENTS_HOLDER_UPDATED, PROC_REF(on_reagents_update))
	AddElement(/datum/element/swabable, CELL_LINE_TABLE_SNAIL, CELL_VIRUS_TABLE_GENERIC_MOB, 1, 5)
	update_appearance(UPDATE_ICON) // DARKPACK EDIT ADD - OVERLAYS - Shells are now overlays
	AddElement(/datum/element/animal_variety, base_icon_state, pick("brown", "yellow", "green"), TRUE) // DARKPACK EDIT ADD - Variants

	if (minion_path)
		AddElement(/datum/element/regal_rat_minion, converted_path = minion_path, success_balloon = "gurgle", pet_commands = GLOB.regal_rat_minion_commands)

	if(should_be_holdable)
		AddElement(/datum/element/can_be_held)

/mob/living/basic/snail/proc/on_entered(datum/source, obj/effect/decal/cleanable/food/salt/potential_salt)
	SIGNAL_HANDLER
	if(istype(potential_salt))
		on_salt_exposure() //immediately perish

/mob/living/basic/snail/proc/on_reagents_update(datum/source)
	SIGNAL_HANDLER
	if(reagents.has_reagent(/datum/reagent/consumable/salt))
		on_salt_exposure()

/mob/living/basic/snail/Moved(atom/old_loc, movement_dir, forced, list/old_locs, momentum_change)
	. = ..()
	if(!isturf(loc))
		return
	if(locate(/obj/effect/decal/cleanable/food/salt) in loc.contents)
		on_salt_exposure()

/mob/living/basic/snail/proc/on_salt_exposure()
	if(stat == DEAD)
		return
	visible_message(
		span_danger("[src] shows a strong reaction after tasting some salt!"),
		span_userdanger("You show a strong reaction after tasting some salt."),
	)
	apply_damage(500) //ouch

/mob/living/basic/snail/mob_pickup(mob/living/user)
	var/obj/item/mob_holder/snail/holder = new(get_turf(src), src, held_state, head_icon, held_lh, held_rh, worn_slot_flags)
	SEND_SIGNAL(src, COMSIG_LIVING_SCOOPED_UP, user, holder)
	var/display_message = "[user] [HAS_TRAIT(src, TRAIT_MOVE_FLOATING) ? "scoops up [src]" : "peels [src] off the ground"]!"
	user.visible_message(span_warning(display_message))
	user.put_in_hands(holder)

/mob/living/basic/snail/update_icon_state()
	if(stat != DEAD)
		icon_state = HAS_TRAIT(src, TRAIT_SHELL_RETREATED) ? "[base_icon_state]_hidden" : "[base_icon_state]" // DARKPACK EDIT CHANGE - ICON NAME CHANGE
	else // DARKPACK EDIT CHANGE - DEAD ICON
		icon_dead = "snail_dead" // DARKPACK EDIT CHANGE - DEAD ICON

	return ..()


/// This snail is going to try and beat you up
/mob/living/basic/snail/angry
	name = "sewer snail"
	gold_core_spawnable = HOSTILE_SPAWN
	// DARKPACK EDIT CHANGE START - ICON CHANGES
	icon_state = "brown_snail" // NAME
	icon_living = "brown_snail" // NAME
	icon_dead = "snail_sewers_dead" // N/A - Handled Differently
	base_icon_state = "snail" // ADD
	snail_type = "snail_sewers" // ADD
	// DARKPACK EDIT CHANGE START - ICON CHANGES
	health = 40
	maxHealth = 40
	melee_damage_lower = 5
	melee_damage_upper = 8
	obj_damage = 8
	should_be_holdable = FALSE
	minion_path = null
	ai_controller = /datum/ai_controller/basic_controller/snail/trash

/mob/living/basic/snail/angry/update_icon_state()
	if(stat != DEAD)
		icon_state = HAS_TRAIT(src, TRAIT_SHELL_RETREATED) ? "[base_icon_state]_hidden" : "[base_icon_state]" // DARKPACK EDIT CHANGE - ICON NAME CHANGE
	else // DARKPACK EDIT CHANGE - DEAD ICON
		icon_dead = "snail_sewers_dead" // DARKPACK EDIT CHANGE - DEAD ICON

	return ..()

///snail's custom holder object
/obj/item/mob_holder/snail

/obj/item/mob_holder/snail/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(!istype(interacting_with, /obj/machinery/hydroponics))
		return NONE

	. = ITEM_INTERACT_BLOCKING
	if(held_mob.stat == DEAD)
		user.balloon_alert(user, "it's dead!")
		return

	if(locate(type) in interacting_with)
		user.balloon_alert(user, "already has snail!")
		return

	if(!do_after(user, 2 SECONDS, interacting_with))
		return

	forceMove(interacting_with)
	return ITEM_INTERACT_SUCCESS

// DARKPACK EDIT ADD START - OVERLAYS - Shells are now overlays
/mob/living/basic/snail/update_overlays()
	. = ..()

	if(stat == DEAD)
		shell_mode = ""
		return

	else if(snail_type == "snail")
		if(HAS_TRAIT(src, TRAIT_SHELL_RETREATED))
			shell_mode = "snail_shell_hidden"
		else
			shell_mode = "snail_shell"

	else if(snail_type == "snail_sewers")
		if(HAS_TRAIT(src, TRAIT_SHELL_RETREATED))
			shell_mode = "snail_shell_sewers_hidden"
		else
			shell_mode = "snail_shell_sewers"

	shelly = mutable_appearance(icon, shell_mode)
	. = shell_mode
// DARKPACK EDIT ADD END - OVERLAYS - Shells are now overlays
