/datum/component/ambience_memory
	var/list/areas_entered
	var/mob/current

/datum/component/ambience_memory/Initialize()
	if(!istype(parent, /datum/mind))
		return COMPONENT_INCOMPATIBLE
	var/datum/mind/brain = parent
	if(!brain.current)
		return COMPONENT_INCOMPATIBLE
	current = brain.current
	RegisterSignal(current, COMSIG_ENTER_AREA, PROC_REF(check_ambience_description))
	RegisterSignal(parent, COMSIG_MIND_TRANSFERRED, PROC_REF(register_new_mob))


/datum/component/ambience_memory/proc/register_new_mob(datum/source, mob/new_mob)
	UnregisterSignal(current, COMSIG_ENTER_AREA)
	RegisterSignal(new_mob, COMSIG_ENTER_AREA, PROC_REF(check_ambience_description))
	current = new_mob

/datum/component/ambience_memory/proc/check_ambience_description(datum/source, area/area_entered)
	SIGNAL_HANDLER

	if(!area_entered || !istype(area_entered, /area/vtm))
		return

	var/area/vtm/ambience_area_entered = area_entered

	if(!ambience_area_entered.ambience_message)
		return

	if(LAZYFIND(areas_entered, ambience_area_entered.ambience_message))
		return

	if(current.stat >= HARD_CRIT || current.is_blind())
		return

	if(isliving(current))
		var/mob/living/current_living = current
		if(current_living.IsSleeping() || current_living.IsUnconscious())
			return

	if(!current.mind)
		CRASH("SOMEHOW, a mindless mob is registered to the ambience_memory signal!")

	LAZYADD(areas_entered, ambience_area_entered.ambience_message)

	to_chat(current, span_notice("<i>[ambience_area_entered.ambience_message]</i>"))


/obj/effect/mapping_helpers/area_ambience_text
	icon_state = "area_text"
	var/text_to_load

/obj/effect/mapping_helpers/area_ambience_text/Initialize(mapload)
	. = ..()
	var/area/vtm/ambience_area = get_area(src)
	if(istype(ambience_area))
		ambience_area.ambience_message = text_to_load
