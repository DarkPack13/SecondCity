
//------------Mask------------
/obj/item/clothing/mask/gas/darkpack/military
	name = "\improper Military Gas Mask"
	desc = "A close-fitting tactical gas mask designed to protect against biological hazards and public accountability."
	icon_state = "gasmask_NG"
	icon = 'modular_darkpack/modules/ert/icons/clothing.dmi'
	inhand_icon_state = null
	worn_icon = 'modular_darkpack/modules/ert/icons/worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/ert/icons/onfloor.dmi')
	flags_inv = HIDEFACIALHAIR | HIDEFACE | HIDEEYES | HIDEEARS | HIDEHAIR | HIDESNOUT
	visor_flags_inv = 0
	flags_cover = MASKCOVERSMOUTH | MASKCOVERSEYES | PEPPERPROOF
	visor_flags_cover = MASKCOVERSMOUTH | MASKCOVERSEYES | PEPPERPROOF
	fishing_modifier = 2
	pepper_tint = FALSE
	brand = "herculean"


/obj/item/clothing/mask/gas/darkpack/military/worn_overlays(mutable_appearance/standing, isinhands, icon_file, bodyshape = NONE)
	. = ..()
	if(!isinhands)
		. += emissive_appearance('modular_darkpack/modules/ert/icons/worn.dmi', "gasmask_emissive", src, alpha = src.alpha)

/obj/item/clothing/mask/gas/darkpack/military/pentex
	name = "\improper Corporate Gas Mask"
	desc = "Provides protection from smoke, smog, and whatever biological horror is rampaging through your clandestine laboratory."
	icon_state = "gasmask_pentex"
	brand = "endron"

//TODO: Finish CBRN Detachment + Equipment, masks are added seperately for atomization purposes

//I hate life
/obj/item/gun/ballistic/rocketlauncher/darkpack
	name = "\improper RPG-7"
	desc = "A reusable rocket propelled grenade launcher. An arrow pointing toward the front of the launcher \
		alongside the words \"Front Toward Enemy\" are printed on the tube."
	icon = 'modular_darkpack/modules/ert/icons/64x32weapons.dmi'
	lefthand_file = 'modular_darkpack/modules/ert/icons/righthand.dmi'
	righthand_file = 'modular_darkpack/modules/ert/icons/lefthand.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/ert/icons/48x32floor.dmi')
	worn_icon = 'modular_darkpack/modules/ert/icons/worn.dmi'
	icon_state = "rpg7"
	inhand_icon_state = "rpg7"
	worn_icon_state = "rpg7"
	slot_flags = ITEM_SLOT_BACK
	w_class = WEIGHT_CLASS_BULKY
	pin = /obj/item/firing_pin
	can_muzzle_flash = FALSE
	var/safety = TRUE

/obj/item/gun/ballistic/rocketlauncher/darkpack/examine(mob/user)
	. = ..()
	. += span_notice("Its safety appears to be <b>[safety ? "Enabled" : "Disabled"]</b>.")

/obj/item/gun/ballistic/rocketlauncher/darkpack/update_overlays()
	. = ..()
	if(get_ammo())
		. += "rpg7_loaded"

/obj/item/gun/ballistic/rocketlauncher/darkpack/worn_overlays(mutable_appearance/standing, isinhands, icon_file, bodyshape = NONE)
	. = ..()
	if(get_ammo())
		if(!isinhands)
			. += mutable_appearance(icon_file, "[worn_icon_state]_l")
		else
			. += mutable_appearance(icon_file, "[inhand_icon_state]_l")

/obj/item/gun/ballistic/rocketlauncher/darkpack/try_fire_gun(atom/target, mob/living/user, params)
	if(safety)
		balloon_alert(user, "unable to fire with safety!")
		return FALSE

	return ..()

/obj/item/gun/ballistic/rocketlauncher/darkpack/update_icon_state()
	if(safety)
		inhand_icon_state = "rpg7"
	else
		inhand_icon_state = "rpg7_w"
	return ..()


/obj/item/gun/ballistic/rocketlauncher/darkpack/click_ctrl_shift(mob/user)
	if(safety)
		safety = FALSE
		balloon_alert(user, "safety disabled!")
	else
		safety = TRUE
		balloon_alert(user, "safety enabled!")
	update_appearance()
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/rocketlauncher/darkpack/add_context(atom/source, list/context, obj/item/held_item, mob/user)
	. = ..()
	if(isnull(held_item))
		context[SCREENTIP_CONTEXT_CTRL_SHIFT_LMB] = "Toggle Safety"
		return CONTEXTUAL_SCREENTIP_SET

/obj/item/gun/ballistic/rocketlauncher/darkpack/budget
	name = "\improper Type 69 RPG" //This is apparently what the chinese version of the RPG-7 is called, dont look at me
	desc = "A reusable rocket propelled grenade launcher. An arrow pointing toward the front of the launcher \
		alongside the words \"Front Toward Enemy\" are printed on the tube."

//Now for ammo

/obj/item/ammo_casing/rocket/darkpack
	name = "Explosive Rocket"
	desc = "A high explosive rocket, mind the back-blast"
	icon = 'modular_darkpack/modules/ert/icons/ammo.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/ert/icons/onfloor.dmi')
	icon_state = "exp"
	base_icon_state = "exp"
	projectile_type = /obj/projectile/bullet/darkpack/vamprocket

/obj/projectile/bullet/darkpack/vamprocket
	icon = 'modular_darkpack/modules/ert/icons/ammo.dmi'
	icon_state = "exp_proj"

	desc = "Oh fuck"
	damage = 170 //Fuck you
	armour_penetration = 100
	dismemberment = 100
	var/gibbing = TRUE

/obj/projectile/bullet/darkpack/vamprocket/on_hit(atom/target, blocked = 0, pierce_hit) //Didnt want to do a modular override here so decided to remake the wheel
	var/gib = FALSE
	if(isliving(target) && gibbing)
		gib = TRUE
	..()

	do_payload(target, gib)
	return BULLET_ACT_HIT

/obj/projectile/bullet/darkpack/vamprocket/proc/do_payload(atom/target, gib = FALSE)
	if(!isliving(target)) //if the target isn't alive, so is a wall or something
		explosion(target, heavy_impact_range = 1, light_impact_range = 2, flame_range = 3, flash_range = 4, explosion_cause = src)
	else
		explosion(target, light_impact_range = 2, flame_range = 3, flash_range = 4,  explosion_cause = src)
		if(gib)
			var/mob/living/gibbed_dude = target
			new /obj/effect/temp_visual/crit(get_turf(gibbed_dude))
			gibbed_dude.gib(DROP_ALL_REMAINS)

/obj/item/ammo_casing/rocket/darkpack/antipersonal
	name = "Anti-Personal 'Rocket'"
	desc = "A dubiously sourced rocket with exposed wiring.. apparently the poor construction material gives excellent fragmentation"
	icon_state = "exp_chn"
	projectile_type = /obj/projectile/bullet/darkpack/vamprocket/ap

/obj/projectile/bullet/darkpack/vamprocket/ap

	icon_state = "exp_chn_proj"
	armour_penetration = 30 //much lower so its theoretically possible to tank
	gibbing = FALSE

//obj/projectile/bullet/darkpack/vamprocket/ap/do_payload(atom/target, gib = FALSE)
	//explosion(target, light_impact_range = 2, flame_range = 3, flash_range = 4, explosion_cause = src)
	//AddComponent(/datum/component/pellet_cloud, projectile_type = /obj/projectile/bullet/shrapnel/mega, magnitude = 7) //this'll hurt


/obj/projectile/bullet/darkpack/vamprocket/ap/do_payload(atom/target, gib = FALSE)
	var/turf/detonation_turf = get_turf(target)
	explosion(target, light_impact_range = 2, flame_range = 3, flash_range = 4, explosion_cause = src)
	if(detonation_turf)
		var/obj/item/grenade/frag/darkpack_shrapnel/carrier = new(detonation_turf) //this is a bit janky but works
		carrier.detonate()



/obj/item/ammo_casing/rocket/darkpack/thermobarbic
	name = "Thermobarbic Rocket"
	icon = 'modular_darkpack/modules/ert/icons/ammo.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/ert/icons/onfloor.dmi')
	icon_state = "thermo"
	base_icon_state = "thermo"
	projectile_type = /obj/projectile/bullet/darkpack/vamprocket/thermobarbic

/obj/projectile/bullet/darkpack/vamprocket/thermobarbic
	icon_state = "thermo_proj"
	desc = "Lord save you."
	damage_type = BURN

/obj/projectile/bullet/darkpack/vamprocket/thermobarbic/proc/do_flames(atom/target)
	var/turf/explode_location = get_turf(src)
	for(var/turf/open/floor in circle_view_turfs(explode_location, 5))
		new /obj/effect/abstract/turf_fire/thermobarbic(floor, 35, "yellow")
	playsound(explode_location, 'modular_darkpack/modules/fire/sounds/explode.ogg', 100, TRUE)

/obj/projectile/bullet/darkpack/vamprocket/thermobarbic/do_payload(atom/target, gib = FALSE)
	if(isliving(target))
		if(gib)
			var/mob/living/gibbed_dude = target
			gibbed_dude.dust(DROP_ALL_REMAINS)
	do_flames(target)

/obj/item/ammo_casing/rocket/darkpack/thermobarbic/chinese
	name = "Thermobarbic 'Rocket'"
	desc = "A dubiously sourced thermobarbic rocket with exposed wiring.. it's probably not gonna kill you?"
	icon = 'modular_darkpack/modules/ert/icons/ammo.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/ert/icons/onfloor.dmi')
	icon_state = "thermo_chn"
	base_icon_state = "thermo_chn"
	projectile_type = /obj/projectile/bullet/darkpack/vamprocket/thermobarbic/chinese

/obj/projectile/bullet/darkpack/vamprocket/thermobarbic/chinese
	damage = 90
	armour_penetration = 40
	dismemberment = 50
	icon_state = "thermo_chn_proj"
	desc = "Lord save you."
	gibbing = FALSE //no fun allowed

/obj/item/grenade/frag/darkpack_shrapnel //holder for the fragmentation
	ex_dev = -1
	ex_heavy = 0
	ex_light = 0
	ex_flame = 0
	shrapnel_type = /obj/projectile/bullet/shrapnel/darkpack
	shrapnel_radius = 7

/obj/item/grenade/frag/darkpack_shrapnel/lesser
	shrapnel_radius = 3

/obj/projectile/bullet/shrapnel/darkpack
	name = "flying shrapnel hunk"
	range = 14
	dismemberment = 15
	ricochets_max = 3
	ricochet_chance = 90
	ricochet_incidence_leeway = 0
	ricochet_decay_chance = 0.9

/obj/projectile/bullet/darkpack/vamprocket/thermobarbic/chinese/do_flames(atom/target)
	var/turf/explode_location = get_turf(src)
	for(var/turf/open/floor in circle_view_turfs(explode_location, 3))
		new /obj/effect/decal/cleanable/gasoline(floor)
	explode_location.ignite_turf(20)
	var/obj/item/grenade/frag/darkpack_shrapnel/lesser/carrier = new(explode_location) //this is a bit janky but works
	carrier.detonate()
	playsound(explode_location, 'modular_darkpack/modules/fire/sounds/explode.ogg', 100, TRUE)

