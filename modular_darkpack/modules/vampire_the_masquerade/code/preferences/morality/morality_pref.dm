/datum/preference/choiced/vtm_morality
	savefile_key = "morality_path"
	savefile_identifier = PREFERENCE_CHARACTER
	category = PREFERENCE_CATEGORY_SECONDARY_FEATURES
	priority = PREFERENCE_PRIORITY_TABLETOP
	main_feature_name = "Path"
	relevant_inherent_trait = TRAIT_VTM_MORALITY
	must_have_relevant_trait = TRUE
	can_randomize = FALSE

/datum/preference/choiced/vtm_morality/create_default_value()
	return /datum/morality/humanity

/datum/preference/choiced/vtm_morality/init_possible_values()
	var/list/values = list()
	for(var/morality_type in subtypesof(/datum/morality))
		var/datum/morality/M = morality_type
		values[initial(M.name)] = morality_type
	return values

/datum/preference/choiced/vtm_morality/is_valid(value)
	return ispath(value, /datum/morality)

/datum/preference/choiced/vtm_morality/serialize(input)
	if(ispath(input))
		var/datum/morality/input_morality = input
		return input_morality::name
	return input

/datum/preference/choiced/vtm_morality/deserialize(input, datum/preferences/preferences)
	var/list/choices = get_choices()
	if(input in choices)
		return choices[input]
	return choices[serialize(create_default_value())]

/datum/preference/choiced/vtm_morality/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	var/datum/st_stat/morality_path/morality/stat_morality = target.storyteller_stats[STAT_MORALITY]
	if(!stat_morality)
		return

	stat_morality.morality_path = new value(target)

/datum/preference/choiced/vtm_morality/post_set_preference(mob/user, value)
	. = ..()
	if(!user)
		return

	var/datum/morality/morality_path = GLOB.morality_paths[value]
	if(!morality_path)
		return

	morality_path.show_lore(user)

/mob/living/proc/is_enlightenment()
	var/datum/st_stat/morality_path/morality/stat_morality = storyteller_stats[STAT_MORALITY]
	if(!stat_morality?.morality_path)
		return FALSE

	if(stat_morality.morality_path.alignment == MORALITY_ENLIGHTENMENT)
		return TRUE
	return FALSE

#define STAGE_FOOL "Fool"
#define STAGE_MADMAN "Madman"
#define STAGE_MANIAC "Maniac"
#define STAGE_LUNATIC "Lunatic"
#define STAGE_FOOL_AGAIN "Fool Again"

GLOBAL_LIST_INIT(malkavian_stages, list(
	STAGE_FOOL = "THE FOOL: The beginning, the fool is the one who does not know what they are, \
		who does not understand the world, and is busy fighting its inner demons. \
		What are these voices and what do they want from me?",
	STAGE_MANIAC = "THE MANIAC: We are in pain! Why are we cursed with such madness, and why is everyone ELSE spared!? \
		The world must PAY for what they have done to me, everyone must feel the same hurt I feel!",
	STAGE_MADMAN = "THE MADMAN: There is still light for those with the eyes to see, what I've gone through is not a curse, \
		it is a liberation of the old limitations of our bodies. Materialism is merely a distraction from what is real. \
		We must seek to teach people the same lessons we have gone through, even if it means being violent.",
	STAGE_LUNATIC = "THE LUNATIC: The world is just big lies built upon bigger lies, is there anything that's real!? \
		There's gotta have something, or some way, to get my message across! Besides, we have Time on our side, and other \
		Malkavians tend to listen to what I have to say...",
	STAGE_FOOL_AGAIN = "THE FOOL: Everything I've known is wrong, and I can't take not knowing what's right anymore! \
		Everyone thinks of me as insane, and in my mind I know that is right. I must start over from there...",
))

/datum/preference/choiced/malkavian_development
	savefile_key = "malkavian_development"
	savefile_identifier = PREFERENCE_CHARACTER
	category = PREFERENCE_CATEGORY_SECONDARY_FEATURES
	priority = PREFERENCE_PRIORITY_TABLETOP
	main_feature_name = "Malkavian Development"
	can_randomize = FALSE
	ttrpg_sources = list(
		/datum/source_book/vtm20 = 137
	)

/datum/preference/choiced/malkavian_development/create_default_value()
	return STAGE_FOOL

/datum/preference/choiced/malkavian_development/init_possible_values()
	return GLOB.malkavian_stages

/datum/preference/choiced/malkavian_development/is_valid(value)
	return (value in GLOB.malkavian_stages)

/datum/preference/choiced/malkavian_development/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	var/clan_value = preferences.read_preference(/datum/preference/choiced/subsplat/vampire_clan)
	var/datum/subsplat/vampire_clan/malkavian/malkavian_clan = clan_value ? get_vampire_clan(clan_value) : null
	if(!malkavian_clan)
		return FALSE

	malkavian_clan.development_stage = value
	if((malkavian_clan.development_stage == STAGE_LUNATIC) || (malkavian_clan.development_stage == STAGE_FOOL_AGAIN))
		var/datum/action/cooldown/malk_hivemind/hivemind = new(target)
		hivemind.Grant(target)

/datum/preference/choiced/malkavian_development/is_accessible(datum/preferences/preferences)
	var/clan_value = preferences.read_preference(/datum/preference/choiced/subsplat/vampire_clan)
	var/datum/subsplat/vampire_clan/malkavian/malkavian_clan = clan_value ? get_vampire_clan(clan_value) : null
	if(!malkavian_clan)
		return FALSE
	return ..()

/datum/preference/choiced/malkavian_development/post_set_preference(mob/user, value)
	. = ..()
	if(!user)
		return

	to_chat(user, "Stages of Malkavian Development are the varying stages of insanity that Malkavians go though. While the majority of Malkavians will stop at Maniac, \
		those who proceed onto the later stages end up being the leaders of the Clan, unrelated to Primogen positions.")
	to_chat(user, GLOB.malkavian_stages[value])
