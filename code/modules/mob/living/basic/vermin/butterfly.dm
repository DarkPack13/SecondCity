/mob/living/basic/butterfly
	name = "butterfly"
	desc = "A colorful butterfly, how'd it get up here?"
	icon = 'modular_darkpack/master_files/icons/mobs/simple/animals.dmi' // DARKPACK EDIT ADD - ICON SOURCE CHANGE
	icon_state = "butterfly_colored"
	icon_living = "butterfly_colored"
	icon_dead = "butterfly_dead_colored"

	response_help_continuous = "shoos"
	response_help_simple = "shoo"
	response_disarm_continuous = "brushes aside"
	response_disarm_simple = "brush aside"
	response_harm_continuous = "squashes"
	response_harm_simple = "squash"
	speak_emote = list("flutters")
	friendly_verb_continuous = "nudges"
	friendly_verb_simple = "nudge"

	maxHealth = 2
	health = 2

	density = FALSE
	pass_flags = PASSTABLE | PASSGRILLE | PASSMOB
	mob_size = MOB_SIZE_TINY
	mob_biotypes = MOB_ORGANIC | MOB_BUG
	gold_core_spawnable = FRIENDLY_SPAWN

	greyscale_config = /datum/greyscale_config/butterfly // DARKPACK EDIT ADD START - Icon Variety
	ai_controller = /datum/ai_controller/basic_controller/butterfly
	feral_whispers_difficulty = 8 // DARKPACK EDIT ADD - Animalism Rework

/mob/living/basic/butterfly/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/simple_flying)

	// DARKPACK EDIT CHANGE START - Icon Variety
	apply_colour()
	//var/newcolor = rgb(rand(0, 255), rand(0, 255), rand(0, 255))
	//add_atom_colour(newcolor, FIXED_COLOUR_PRIORITY)
	// DARKPACK EDIT CHANGE END - Icon Variety
	ADD_TRAIT(src, TRAIT_VENTCRAWLER_ALWAYS, INNATE_TRAIT)
	AddElement(/datum/element/swabable, CELL_LINE_TABLE_BUTTERFLY, CELL_VIRUS_TABLE_GENERIC_MOB, cell_line_amount = 1, virus_chance = 5)

// DARKPACK EDIT ADD START - Icon Variety
/mob/living/basic/butterfly/proc/apply_colour()
	if(!greyscale_config)
		return

	if(!greyscale_colors)
		// Generate a random valid lizard color for our plushie friend
		var/butterfly_color = "#" + random_color()
		var/list/butterfly_hsv = rgb2hsv(butterfly_color)

		// If our color is too dark, use the classic green lizard plush color
		if(butterfly_hsv[3] < 50)
			butterfly_color = "#66ff33"

		set_greyscale(colors = list(butterfly_color))
// DARKPACK EDIT ADD END - Icon Variety

/mob/living/basic/butterfly/bee_friendly()
	return TRUE //treaty signed at the Beeneeva convention

/datum/ai_controller/basic_controller/butterfly
	behavior_tree_json = "code/modules/mob/living/basic/vermin/butterfly.bt.json"

/mob/living/basic/butterfly/lavaland
	unsuitable_atmos_damage = 0

/mob/living/basic/butterfly/lavaland/temporary
	name = "strange butterfly"
	basic_mob_flags = DEL_ON_DEATH
	/// The atom that's spawning the butterflies
	var/atom/source = null
	/// Max distance in tiles before the butterfly despawns
	var/max_distance = 5
	/// Whether the butterfly will be destroyed at the end of its despawn timer
	var/will_be_destroyed = FALSE
	/// Despawn timer of the butterfly
	var/despawn_timer = 0

/mob/living/basic/butterfly/lavaland/temporary/Initialize(mapload)
	. = ..()
	START_PROCESSING(SSprocessing, src)

/mob/living/basic/butterfly/lavaland/temporary/Destroy()
	STOP_PROCESSING(SSprocessing, src)
	return ..()

/mob/living/basic/butterfly/lavaland/temporary/process()
	if(should_despawn())
		if(will_be_destroyed)
			return
		will_be_destroyed = TRUE
		despawn_timer = addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living/basic/butterfly/lavaland/temporary, fadeout)), 5 SECONDS, TIMER_STOPPABLE)
		return

	if(will_be_destroyed)
		// Cancels the butterfly being destroyed
		will_be_destroyed = FALSE
		deltimer(despawn_timer)

/// Checks whether the butterfly should be despawned after the next check, based on distance from source
/mob/living/basic/butterfly/lavaland/temporary/proc/should_despawn()
	if(QDELETED(source))
		return TRUE
	if(get_dist(source, src) > max_distance)
		return TRUE
	return FALSE

/// Fade the butterfly out before deleting it.
/// Looks much better than it just blipping out of existence
/mob/living/basic/butterfly/lavaland/temporary/proc/fadeout()
	animate(src, alpha = 0, 1 SECONDS)
	QDEL_IN(src, 1 SECONDS)

/mob/living/basic/butterfly/lavaland/temporary/examine(mob/user)
	. = ..()
	. += span_notice("Something about it seems unreal...")
