// Organs and limbs are applied where it makes sense to limited behavoir.
// e.g only the proper dogs on all 4s get the brain as that is to restrict there use of tools and force biting.

/obj/item/bodypart/head/fera
	// limb_id = SPECIES_FERA
	head_flags = NONE
	unarmed_attack_sound = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/werewolf_bite.ogg'

/obj/item/bodypart/head/fera/aggravated
	attack_type = AGGRAVATED

/obj/item/bodypart/chest/fera
	// limb_id = SPECIES_FERA

/obj/item/bodypart/chest/fera/bestial

/obj/item/bodypart/chest/fera/bestial/update_mob_heights(mob/living/carbon/human/holder)
	if(HAS_TRAIT(holder, TRAIT_DWARF))
		return HUMAN_HEIGHT_MEDIUM

	if(HAS_TRAIT(holder, TRAIT_TOO_TALL))
		return HUMAN_HEIGHT_TALLEST

	return HUMAN_HEIGHT_TALL

/obj/item/bodypart/arm/left/fera
	// limb_id = SPECIES_FERA
	unarmed_sharpness = SHARP_EDGED
	unarmed_attack_verbs = list("claw")
	unarmed_attack_verbs_continuous = list("claws")
	appendage_noun = "paw"
	unarmed_attack_effect = ATTACK_EFFECT_CLAW
	unarmed_attack_sound = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/werewolf_bite.ogg'
	unarmed_miss_sound = 'sound/items/weapons/slashmiss.ogg'

/obj/item/bodypart/arm/left/fera/aggravated
	attack_type = AGGRAVATED

/obj/item/bodypart/arm/right/fera
	// limb_id = SPECIES_FERA
	unarmed_sharpness = SHARP_EDGED
	unarmed_attack_verbs = list("claw")
	unarmed_attack_verbs_continuous = list("claws")
	appendage_noun = "paw"
	unarmed_attack_effect = ATTACK_EFFECT_CLAW
	unarmed_attack_sound = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/werewolf_bite.ogg'
	unarmed_miss_sound = 'sound/items/weapons/slashmiss.ogg'

/obj/item/bodypart/arm/right/fera/aggravated
	attack_type = AGGRAVATED

/obj/item/bodypart/arm/left/fera/aggravated/warform/Initialize(mapload)
	held_hand_offset = new(
		attached_part = src,
		feature_key = OFFSET_HELD,
		offset_x = list("south" = 10 , "north" = 12 , "east" = 16, "west" = -2),
		offset_y = list("south" = 10, "north" = 16 , "east" = 10 ,"west" = 9),
	)
	return ..()

/obj/item/bodypart/arm/right/fera/aggravated/warform/Initialize(mapload)
	held_hand_offset = new(
		attached_part = src,
		feature_key = OFFSET_HELD,
		offset_x = list("south" = 10 , "north" = 12 , "east" = 18 ,"west" = -2),
		offset_y = list("south" = 10, "north" = 16 , "east" = 8 ,"west" = 9),
	)
	return ..()

/obj/item/bodypart/leg/left/fera
	unarmed_sharpness = SHARP_EDGED
	// limb_id = SPECIES_FERA
	footprint_sprite = FOOTPRINT_SPRITE_CLAWS

/obj/item/bodypart/leg/left/fera/heavy
	special_footstep_sounds = list(list('modular_darkpack/modules/werewolf_the_apocalypse/sounds/hefty_step.ogg'), 60, 15)

/obj/item/bodypart/leg/right/fera
	unarmed_sharpness = SHARP_EDGED
	// limb_id = SPECIES_FERA
	footprint_sprite = FOOTPRINT_SPRITE_CLAWS

/obj/item/bodypart/leg/right/fera/heavy
	special_footstep_sounds = list(list('modular_darkpack/modules/werewolf_the_apocalypse/sounds/hefty_step.ogg'), 60, 15)

// Specificly to restrict use of tools... because that was moved to the brain..
/obj/item/organ/brain/fera
	name = "exotic brain"
	organ_traits = list(TRAIT_LITERATE, TRAIT_CAN_STRIP)

/obj/item/organ/brain/fera/get_attacking_limb(mob/living/carbon/human/target)
	if(!HAS_TRAIT(owner, TRAIT_ADVANCEDTOOLUSER) || HAS_TRAIT(owner, TRAIT_FERAL_BITER))
		return owner.get_bodypart(BODY_ZONE_HEAD)
	return ..()

/obj/item/organ/tongue/fera
	name = "exotic tongue"
	languages_native = list(/datum/language/garou_tongue, /datum/language/primal_tongue)
	disliked_foodtypes = GROSS | CLOTH | BUGS
	toxic_foodtypes = TOXIC | CHOCOLATE

// Garou tongues can speak all default + garou tongue
/obj/item/organ/tongue/fera/get_possible_languages()
	return ..() + list(/datum/language/garou_tongue, /datum/language/primal_tongue)

// Stop Lupus and Hispo speaking human languages
/obj/item/organ/tongue/fera/beast

/obj/item/organ/tongue/fera/beast/get_possible_languages()
	return list(/datum/language/garou_tongue, /datum/language/primal_tongue)


/// Corax Tongues ///

/// Generic Corax tongue ///
/obj/item/organ/tongue/fera/corvid
	name = "corvid beak"
	attack_verb_continuous = list("pecks", "stabs")
	attack_verb_simple = list("peck", "stab")
	say_mod = "gronks"
	disliked_foodtypes = GROSS | CLOTH
	modifies_speech = TRUE
	emote_sounds = list(
		/datum/emote/living/scream::key = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/corvids/corvid_alarm.ogg',
		/datum/emote/living/carbon/cry::key = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/corvids/corvid_cry.ogg',
		/datum/emote/living/laugh::key = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/corvids/corvid_cackling.ogg',
	)
	var/static/list/potential_mimic_mods = list("mimics", "repeats", "copies")
	var/static/list/potential_mimic_caws_front = list("|Caw|, ", "+Hark!+ ", "|Ca-caw|, ", "+CAAAW!+ ", "|Cawwww|, ", "+Caw, caw!+ ")
	var/static/list/potential_mimic_caws_middle = list("|caw|", "|hark|", "|ca-caw|", "+CAAAW!+", "|caw, caw|")
	var/list/caw_the_sees = new(list())

/*
					|	To try to convey corvid mimicry over actual full speech we limit
	Corvid-tongue	|	their wording and pick out random (but still in-order) words
					|	alongside some other quirks. Please use the element for non-carbons.
*/

/obj/item/organ/tongue/fera/corvid/on_bodypart_insert(obj/item/bodypart/head)
	. = ..()
	add_organ_trait(TRAIT_CORVID_TONGUE)
	// Logic for c -> caws - formatting for Cc's at the start/middle and Cc's at the end
	caw_the_sees[regex(@"C(?=[B-Zb-z])", "g")] = list("Caw-", "Ca-")
	caw_the_sees[regex(@"c(?=[B-Zb-z])", "g")] = list("caw-", "ca-")
	caw_the_sees[regex(@"(?<=[A-Za-z])C\b", "g")] = "Caw"
	caw_the_sees[regex(@"(?<=[A-Za-z])c\b", "g")] = "caw"
	owner.AddComponent(/datum/component/speechmod, replacements = caw_the_sees)

//obj/item/organ/tongue/fera/corvid/on_bodypart_remove(obj/item/bodypart/head)
	//. = ..()
	//remove_organ_trait(TRAIT_CORVID_TONGUE)


/// Basic Corax tongue given on feral shift ///
/obj/item/organ/tongue/fera/corvid/basic

/// Speech modification logic for our tongue's non-native languages
/obj/item/organ/tongue/fera/corvid/basic/modify_speech(datum/source, list/speech_args)

	var/message = speech_args[SPEECH_MESSAGE]
	if(message[1] == "*")
		return

	// Language keys
	//if(message[1] == ",w " || ",p ") FIGURE OUT A WAY TO NICELY DO LANGUAGE KEYS
	//	return

	speech_args[SPEECH_SPANS] |= SPAN_ITALICS

	// Safeguarding some things for speech jumbles
	message = replacetext(message, regex(@"(?:^| )[+|_^]+(?: |$)", "ig"), " ") // Strips text span modifiers surrounded in whitespace
	message = replacetext(message, regex(@"(^|\s)([+|_^])([^\s]*(?!\2)[^\s])(?=\s|$)", "g"), "$1$3") // Filters non-pair text span modifiers in a word from the start
	message = replacetext(message, regex(@"(^|\s)([^\s+|_^][^\s]*)([+|_^])(?=\s|$)", "g"), "$1$2") // Filters non-pair text span modifiers in a word from the end
	var/list/message_word_list = splittext(message, " ")
	var/list/message_words = list()
	for(var/word in message_word_list)
		word = LOWER_TEXT(word)
		if(length(word) == 12 || length(word) == 1) // Replace long words and single characters with caws
			message_words += pick(potential_mimic_caws_middle)
			continue
		message_words += word

	// Pick 3-5 of the words in the message and take a backup of the message itself, words under this pass through as normal
	var/word_amount = rand(3, 5)
	var/list/original_message_order = message_words.Copy()
	var/list/drawn_words = list()
	for(var/word_draw in 1 to word_amount)
		drawn_words += pick_n_take(message_words)

	// Remove extra spaces
	message = replacetext(message, regex(@"(\s+)", "g"), " ")
	// Ensure the selected items are still ordered correctly
	drawn_words = original_message_order & drawn_words
	// Pick a mimic say mod
	temp_say_mod = pick(potential_mimic_mods)

	/// Let's make the message!
	message = drawn_words.Join(" ")
	// Handling punctuation a little differently to preserve the original text after jumble
	var/static/regex/ending_punctuation = regex(@"([!?.~;:,-]{1,3})([+|_^]*)$")
	message = replacetext(message, ending_punctuation, "$2")
	message = "[message][find_last_punctuation(speech_args[SPEECH_MESSAGE])]" // Test if I can remove this im too eepy rn
	// Self Explanatory
	if(prob(25))
		message = "[pick(potential_mimic_caws_front)][message]"
	message = capitalize(message)
	if(!length(message))
		message = "[pick(potential_mimic_caws_middle)]"
	speech_args[SPEECH_MESSAGE] = message
	playsound(owner, 'modular_darkpack/modules/emotes/sound/caw.ogg', 50, vary = TRUE)

//	Regex is a visual nightmare that haunts my eyeballs with horrors not designed to be comprehended - Rhys


/// Advanced Corax tongue for Cawcophany ///
/obj/item/organ/tongue/fera/corvid/advanced

// Our Corvid-tongue is present but far less restricting
/obj/item/organ/tongue/fera/corvid/advanced/modify_speech(datum/source, list/speech_args)
	var/message = speech_args[SPEECH_MESSAGE]
	speech_args[SPEECH_SPANS] |= SPAN_ITALICS

	if(prob(25))
		message = "[pick(potential_mimic_caws_front)][message]"
	temp_say_mod = pick(potential_mimic_mods)
	playsound(owner, 'modular_darkpack/modules/emotes/sound/caw.ogg', 50, vary = TRUE)
	. = ..()
