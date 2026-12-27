// W20 p. 259
/datum/status_effect/stacking/silver_bullets
	id = "silver_bullet_stacks"
	tick_interval = 1 TURNS
	delay_before_decay = 1 SCENES
	stacks = 1
	stack_threshold = 5
	max_stacks = 5
	// This renders ONTOP of the mob. Not as a status effect. Which is prob what we need to do.
	// overlay_file = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/silver_dam_status.dmi'
	// overlay_state = "silver"

/datum/status_effect/stacking/silver_bullets/threshold_cross_effect()
	var/datum/splat/werewolf/shifter/splat = get_shifter_splat(owner)
	if(splat)
		splat.adjust_gnosis(-1, TRUE)

//Used for things such as garou silver weakness, corax gold, or fae cold iron.
/obj/projectile/bullet/proc/metal_weakness_damage(mob/living/carbon/human/target, dice = 0, weakness = WEAKNESS_SILVER)
	if(!istype(target))
		return

	switch(weakness)
		if(WEAKNESS_SILVER)
			if(!HAS_TRAIT(target, TRAIT_SILVER_WEAKNESS))
				return
		if(WEAKNESS_GOLD)
			if(!HAS_TRAIT(target, TRAIT_GOLD_WEAKNESS))
				return
		if(WEAKNESS_IRON)
			if(!HAS_TRAIT(target, TRAIT_COLD_IRON_WEAKNESS))
				return
			else if(living_user.is_clan(/datum/subsplat/vampire_clan/kiasyd))
				target.trigger_kindred_frenzy(flavor_text = "iron")
		else
			return

	var/datum/splat/werewolf/shifter/shot_pup_splat = get_shifter_splat(target)
	if(shot_pup_splat)
		var/mob/living/carbon/human/shot_pup = target
		shot_pup.apply_status_effect(STATUS_EFFECT_SILVER_BULLET_STACKS)

		if(!shot_pup_splat.is_breed_form() || iscrinos(shot_pup))
			// IDK. This is might TTRPG inaccurate RN because i think it should acctaully convert ALL the damage to agg not just add some agg to it.
			shot_pup.apply_damage(dice TTRPG_DAMAGE, AGGRAVATED)
	else
		target.apply_damage(dice TTRPG_DAMAGE, AGGRAVATED)

/obj/item/proc/metal_weakness_damage(mob/living/carbon/human/target, dice = 0, weakness = WEAKNESS_SILVER, gnosis_damage = 0)
	if(!istype(target))
		return

	switch(weakness)
		if(WEAKNESS_SILVER)
			if(!HAS_TRAIT(target, TRAIT_SILVER_WEAKNESS))
				return
		if(WEAKNESS_GOLD)
			if(!HAS_TRAIT(target, TRAIT_GOLD_WEAKNESS))
				return
		if(WEAKNESS_IRON)
			if(!HAS_TRAIT(target, TRAIT_COLD_IRON_WEAKNESS))
				return
			else if(living_user.is_clan(/datum/subsplat/vampire_clan/kiasyd))
				target.trigger_kindred_frenzy(flavor_text = "cold iron")
		else
			return

	var/datum/splat/werewolf/shifter/shot_pup_splat = get_shifter_splat(target)
	if(shot_pup_splat)
		var/mob/living/carbon/human/shot_pup = target
		shot_pup_splat.adjust_gnosis(-gnosis_damage, TRUE)

		// W20 p. 290 - Werewolves dont take silver damage in breed form because they arent spirits
		if(!shot_pup_splat.is_breed_form() || iscrinos(shot_pup))
			shot_pup.apply_damage(dice TTRPG_DAMAGE, AGGRAVATED)
	else
		target.apply_damage(dice TTRPG_DAMAGE, AGGRAVATED)
