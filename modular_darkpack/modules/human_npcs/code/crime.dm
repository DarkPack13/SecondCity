/mob/living/carbon/human/npc/proc/witness_crime(datum/crime_report/report)
	if(!ai_controller)
		return

	var/mob/living/criminal = report.criminal?.resolve()
	var/mob/living/victim = report.victim?.resolve()

	var/ai_responsibility = ai_controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY)

	var/should_report = TRUE

	if(ai_responsibility <= NPC_RESPONSIBILITY_CRIMINAL)
		should_report = FALSE

	var/ai_reputation = criminal ? ai_controller.get_npc_reputation(criminal) : 0
	if(ai_responsibility <= 90)
		if(ai_reputation < ai_responsibility)
			should_report = FALSE // We can let you slide because your our friend.

		var/chance_to_report = ai_responsibility
		if(victim == src) // THATS ME. HELP!!
			chance_to_report *= 2

		if(!prob(chance_to_report))
			should_report = FALSE

	if(criminal)
		if(victim == src)
			ai_controller.change_npc_reputation(criminal, -10)
		else if(should_report)
			ai_controller.change_npc_reputation(criminal, -5)

	if(should_report)
		ai_controller.set_blackboard_key(BB_WITNESSED_CRIME, report)

/proc/alert_crime_bystanders(crime_type, mob/living/victim, mob/living/criminal, search_range = DEFAULT_SIGHT_DISTANCE)
	var/turf/location = get_turf(victim) || get_turf(criminal)
	var/datum/crime_report/crime = new(crime_type, location, criminal, victim)
	for(var/mob/living/carbon/human/npc/nearby_npc in oviewers(search_range, victim || criminal))
		nearby_npc.witness_crime(crime)

/mob/living/carbon/human/npc/proc/punish_killer(mob/living/carbon/human/killer)
	if(!istype(killer))
		return

	SEND_SIGNAL(killer, COMSIG_PATH_HIT, -1, 0, FALSE, 8)
	killer.killed_count += 1
	if(!killer.warrant && !killer.ignores_warrant)
		if(killer.killed_count >= 5)
			killer.warrant = TRUE
			SEND_SOUND(killer, sound('modular_darkpack/modules/deprecated/sounds/suspect.ogg', volume = 75))
			to_chat(killer, span_userdanger("<b>POLICE ASSAULT IN PROGRESS</b>"))
		else
			SEND_SOUND(killer, sound('modular_darkpack/modules/deprecated/sounds/sus.ogg', volume = 75))
			to_chat(killer, span_userdanger("<b>SUSPICIOUS ACTION (murder)</b>"))

/datum/crime_report
	var/crime_type
	var/datum/weakref/crime_location
	var/datum/weakref/criminal
	var/datum/weakref/victim
	var/creation_time
	/// If an NPC reports this, what clothing they saw.
	var/clothing_desc

	/// Report has hit the police already.
	var/reported = FALSE

/datum/crime_report/New(crime_type, crime_location, criminal, victim)
	. = ..()
	src.crime_type = crime_type
	src.crime_location = WEAKREF(crime_location)
	src.criminal = WEAKREF(criminal)
	src.victim = WEAKREF(victim)

	creation_time = world.time

/datum/crime_report/Topic(href, href_list)
	if(href_list["navigate_to"])
		var/mob/living/carbon/human/clicker = astype(usr)
		if(!clicker)
			return
		if(HAS_TRAIT(clicker, TRAIT_INCAPACITATED))
			return
		if(!length(clicker.get_all_contents_type(/obj/item/radio/headset/darkpack/police)))
			to_chat(clicker, span_notice("You need a police radio!"))
			return
		var/turf/tracking_location = crime_location?.resolve()
		if(!tracking_location)
			return
		clicker.create_navigation_line(tracking_location)
	return ..()
