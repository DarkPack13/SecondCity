// starting points loosely based on the initla wolf and bat forms. start from this and shift around it instead of rawdogging whtaever stats the animal normally has.
#define PROTEAN_FIGHT_FORM_STATBLOCK \
	bloodquality = BLOOD_QUALITY_NORMAL; \
	bloodpool = 10; \
	maxbloodpool = 10; \
	maxHealth = 300; \
	health = 300; \
	obj_damage = 30; \
	melee_damage_lower = 20; \
	melee_damage_upper = 20; \
	wound_bonus = -5; \
	exposed_wound_bonus = 10; \
	speed = -0.75;

#define PROTEAN_FLIGHT_FORM_STATBLOCK \
	bloodquality = BLOOD_QUALITY_NORMAL; \
	bloodpool = 10; \
	maxbloodpool = 10; \
	maxHealth = 200; \
	health = 200; \
	obj_damage = 5; \
	melee_damage_lower = 15; \
	melee_damage_upper = 15; \
	wound_bonus = -5; \
	exposed_wound_bonus = 10; \
	speed = -0.5; \
	mob_size = MOB_SIZE_SMALL;


/datum/action/cooldown/spell/shapeshift/gangrel/beast_form
	name = "Gangrel Form"
	desc = "Take on the shape of an animal."

	possible_shapes = list(
		/mob/living/basic/bat/protean,
		/mob/living/basic/pet/dog/wolf/protean,
	)

	var/chosen_icon_state
	// Ough. honestly mobs need an equivelent to
	var/static/list/shape_colors = list(
		/mob/living/basic/pet/cat/darkpack/protean = list(
			"brown" = "cat3",
			"white" = "cat4",
			"black" = "cat5",
			"gray" = "cat6",
			"blue" = "cat7",
			"tabby" = "cat8",
			"silver" = "cat9",
		),
		/mob/living/basic/pet/dog/wolf/protean = list(
			"black" = "wolf1",
			"gray" = "wolf2",
			"red" = "wolf3",
			"white" = "wolf4",
			"ginger" = "wolf5",
			"brown" = "wolf6",
		),
		/mob/living/basic/pet/dog/darkpack/protean = list(
			"ginger" = "dog1",
			"white" = "dog2",
			"black" = "dog3",
			"gray" = "dog4",
			"red" = "dog5",
			"olive" = "dog6",
		),
		/mob/living/basic/corvid/crow/protean = list(
			"black" = "black",
			"brown" = "brown",
			"white" = "white",
			"green" = "green",
			"gray" = "gray",
			"red" = "red",
		),
	)

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form/Grant(mob/grant_to)
	. = ..()
	if(ishuman(grant_to))
		var/mob/living/carbon/human/grant_to_human = grant_to
		if(grant_to_human.is_clan(/datum/subsplat/vampire_clan/gangrel))
			possible_shapes += list(
				/mob/living/basic/bear/vampire/protean,
				/mob/living/basic/pet/dog/darkpack/protean,
				/mob/living/basic/pet/cat/darkpack/protean,
				/mob/living/basic/corvid/crow/protean,
			)

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form/before_cast(mob/living/cast_on)
	if(shapeshift_type)
		return ..()

	. = ..()
	if(. & SPELL_CANCEL_CAST)
		shapeshift_type = null
		return

	var/list/colors = shape_colors[shapeshift_type]
	if(!colors)
		return

	var/atom/shape_path = shapeshift_type
	var/list/color_images = list()
	for(var/color_name in colors)
		color_images[color_name] = image(icon = initial(shape_path.icon), icon_state = colors[color_name])

	var/picked_color = show_radial_menu(
		cast_on,
		cast_on,
		color_images,
		custom_check = CALLBACK(src, PROC_REF(check_menu), cast_on),
		radius = 38,
		tooltips = TRUE,
	)
	if(QDELETED(src) || QDELETED(owner) || !can_cast_spell(feedback = FALSE))
		shapeshift_type = null
		return . | SPELL_CANCEL_CAST
	if(!picked_color)
		return .

	chosen_icon_state = colors[picked_color]

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form/create_shapeshift_mob(atom/loc)
	var/mob/living/basic/new_shape = ..()
	if(!chosen_icon_state)
		return new_shape

	new_shape.icon_living = chosen_icon_state
	if(istype(new_shape, /mob/living/basic/corvid))
		var/mob/living/basic/corvid/crow = new_shape
		crow.sprite_color = chosen_icon_state
		crow.icon_dead = chosen_icon_state
	else
		new_shape.icon_dead = "[chosen_icon_state]_dead"
	new_shape.update_appearance(UPDATE_ICON)
	return new_shape

// FIGHT FORMS
/mob/living/basic/pet/dog/wolf/protean
	PROTEAN_FIGHT_FORM_STATBLOCK
	random_wolf_color = FALSE

/mob/living/basic/pet/dog/darkpack/protean
	PROTEAN_FIGHT_FORM_STATBLOCK

/mob/living/basic/pet/cat/darkpack/protean
	PROTEAN_FIGHT_FORM_STATBLOCK
	random_cat_color = FALSE

/mob/living/basic/bear/vampire/protean
	PROTEAN_FIGHT_FORM_STATBLOCK

// FLIGHT FORMS
/mob/living/basic/bat/protean
	PROTEAN_FLIGHT_FORM_STATBLOCK

/mob/living/basic/corvid/crow/protean
	PROTEAN_FLIGHT_FORM_STATBLOCK


/mob/living/basic/gangrel
	name = "horrid form"
	desc = "The pinnacle of bestial terror. Unbelievably tough."
	icon = 'modular_darkpack/modules/deprecated/icons/32x48.dmi'
	icon_state = "gangrel_f"
	icon_living = "gangrel_f"
	mob_biotypes = MOB_ORGANIC|MOB_HUMANOID
	mob_size = MOB_SIZE_LARGE
	speed = -0.4
	maxHealth = 275
	health = 275
	butcher_results = list(/obj/item/stack/sheet/meat = 10)
	melee_damage_lower = 30
	melee_damage_upper = 30
	attack_verb_continuous = "slashes"
	attack_verb_simple = "slash"
	attack_sound = 'sound/items/weapons/slash.ogg'
	combat_mode = TRUE
	bloodpool = 10
	maxbloodpool = 10
	held_items = list(null, null)
	ai_controller = /datum/ai_controller/basic_controller/simple/simple_hostile_obstacles

/mob/living/basic/gangrel/hostile
	faction = list(FACTION_HOSTILE)

/mob/living/basic/gangrel/better
	maxHealth = 325
	health = 325
	melee_damage_lower = 35
	melee_damage_upper = 35
	speed = -0.6

/mob/living/basic/gangrel/better/hostile
	faction = list(FACTION_HOSTILE)

/mob/living/basic/gangrel/best
	icon_state = "gangrel_m"
	icon_living = "gangrel_m"
	maxHealth = 400
	health = 400
	melee_damage_lower = 40
	melee_damage_upper = 40
	speed = -0.8

/mob/living/basic/gangrel/best/hostile
	faction = list(FACTION_HOSTILE)

#undef PROTEAN_FIGHT_FORM_STATBLOCK
#undef PROTEAN_FLIGHT_FORM_STATBLOCK
