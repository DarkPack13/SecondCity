/*
					|	To try to convey corvid (or other) mimicry over actual full speech we
	Corvid-tongue	|	limit their wording and pick out random (but still in-order) words
	|				|	alongside some other quirks. Use the related organ for carbons.
*/
/datum/element/corvid_tongue

/datum/element/corvid_tongue/Attach(datum/target)
	. = ..()
	if(!HAS_TRAIT(target, TRAIT_CORVID_TONGUE))
		stack_trace("[type] added to [target] without adding TRAIT_CORVID_TONGUE first. Please use AddElementTrait instead.")
		return ELEMENT_INCOMPATIBLE
	else if(iscarbon(target))
		stack_trace("attempted to add [type] to carbon mob [target]. Please use the corvid tongue organ instead.")
		return ELEMENT_INCOMPATIBLE
	// Message Jumbling
	RegisterSignal(target, COMSIG_MOB_SAY, PROC_REF(modify_speech))
	// C-c-cawwww
	var/list/caw_the_sees = list()
	// Logic for c -> caws - formatting for Cc's at the start/middle and Cc's at the end
	caw_the_sees[regex(@"C(?=[B-Zb-z])", "g")] = list("Caw-", "Ca-")
	caw_the_sees[regex(@"c(?=[B-Zb-z])", "g")] = list("caw-", "ca-")
	caw_the_sees[regex(@"(?<=[A-Za-z])C\b", "g")] = "Caw"
	caw_the_sees[regex(@"(?<=[A-Za-z])c\b", "g")] = "caw"
	target.AddComponent(/datum/component/speechmod, replacements = caw_the_sees)

/datum/element/corvid_tongue/Detach(datum/source)
	. = ..()
	source.AddComponent(/datum/component/speechmod) // PROPERLY DELETE THIS TMMR
	UnregisterSignal(source, COMSIG_MOB_SAY)

/// Speech modification logic for our source mob
/datum/element/corvid_tongue/proc/modify_speech(datum/source, list/speech_args)
	SIGNAL_HANDLER

	var/mob/living/speaker = astype(source)
	if(!speaker)
		return

	var/static/list/potential_mimic_caws_front = list("+Caw+, ", "+Hark!+ ", "+Ca-caw+, ", "+CAAAW!+ ", "+Cawwww+, ", "+Caw, caw!+ ")
	var/static/list/potential_mimic_caws_middle = list("|caw|", "|hark|", "|ca-caw|", "+CAAAW!+", "|caw, caw|")

	/// How should our message be spoken?
	speech_args[SPEECH_SPANS] |= SPAN_YELL
	/// Our message
	var/message = speech_args[SPEECH_MESSAGE]
	/// Are we whispering?
	var/whispering

	// Emote check
	if(message[1] != "*")

		// Safeguarding some things for speech jumbles
		message = replacetext(message, regex(@"(?:^| )[+|_^]+(?: |$)", "ig"), " ") // Strips text span modifiers surrounded in whitespace
		message = replacetext(message, regex(@"(^|\s)([+|_^])([^\s]*(?!\2)[^\s])(?=\s|$)", "g"), "$1$3") // Filters non-pair text span modifiers in a word from the start
		message = replacetext(message, regex(@"(^|\s)([^\s+|_^][^\s]*)([+|_^])(?=\s|$)", "g"), "$1$2") // Filters non-pair text span modifiers in a word from the end
		if(message[1] == "#") // Apply whisper later after shuffle
			message = replacetext(message, regex(@"^[#]", "ig"), "")
			whispering = TRUE
		// Make a list of words from the filtered sentence
		var/list/message_word_list = splittext(message, " ")
		var/list/message_words = list()
		for(var/word in message_word_list)
			word = LOWER_TEXT(word)
			if(length(word) == 12 || length(word) == 1) // Replace long words and single characters with caws
				message_words += pick(potential_mimic_caws_middle)
				continue
			message_words += word

		// Pick 3-5 of the words in the message and take a backup of the message itself, words under this pass through as normal
		var/word_amount = rand(2, 4)
		var/list/original_message_order = message_words.Copy()
		var/list/drawn_words = list()
		for(var/word_draw in 1 to word_amount)
			drawn_words += pick_n_take(message_words)

		// Remove extra spaces
		message = replacetext(message, regex(@"(\s+)", "g"), " ")
		// Ensure the selected words and punctuation are still in their original order
		drawn_words = original_message_order & drawn_words

		// Make the new message and caw
		message = drawn_words.Join(" ")
		// Handling punctuation a little differently to preserve the original text after jumble
		var/static/regex/ending_punctuation = regex(@"([!?.~;:,-]{1,3})([|+_]*)$")
		message = replacetext(message, ending_punctuation, "$2")
		message = "[message][find_last_punctuation(speech_args[SPEECH_MESSAGE])]"
		if(prob(25))
			message = "[pick(potential_mimic_caws_front)][message]"
		message = capitalize(message)
		if(!length(message))
			message = "[pick(potential_mimic_caws_middle)]"
		if(whispering)
			message = "#"[message]
		speech_args[SPEECH_MESSAGE] = message
		playsound(speaker, 'modular_darkpack/modules/emotes/sound/caw.ogg', 50, vary = TRUE)
