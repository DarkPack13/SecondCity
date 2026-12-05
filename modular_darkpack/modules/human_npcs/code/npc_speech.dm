/mob/living/proc/realistic_say(message, stop_moving = TRUE, source = CURRENTLY_TYPING_TRAIT)
	if(stop_moving)
		GLOB.move_manager.stop_looping(src)

	if(!message)
		return FALSE
	if(stat >= HARD_CRIT)
		return FALSE
	if(HAS_TRAIT(src, TRAIT_THINKING_IN_CHARACTER))
		return FALSE

	start_talking(message, source)
	return TRUE

/mob/living/proc/start_talking(message, source)
	ADD_TRAIT(src, TRAIT_THINKING_IN_CHARACTER, source)
	create_typing_indicator()
	var/typing_delay = max(3 SECONDS, round(length_char(message) * 0.5))

	addtimer(CALLBACK(src, PROC_REF(finish_talking), message, source), typing_delay)

/mob/living/proc/finish_talking(message, source)
	remove_typing_indicator()
	REMOVE_TRAIT(src, TRAIT_THINKING_IN_CHARACTER, source)
	say(message, forced = "AI Controller")


#warn rework into bt
/mob/living/carbon/human/npc
	var/message_cooldown = 0
	var/repeat_delay = 8 SECONDS
	var/resume_neutral_direction_delay = 4 SECONDS
/mob/living/carbon/human/npc/proc/speak_seldom(phrase, mob/target)
	if(world.time > message_cooldown)
		message_cooldown = world.time + repeat_delay
		realistic_say(phrase)
		dir = get_dir(loc, get_turf(target))
		addtimer(CALLBACK(src, PROC_REF(resume_neutral_direction)), resume_neutral_direction_delay)
/mob/living/carbon/human/npc/proc/resume_neutral_direction()
	dir = initial(dir)
