/mob/living/carbon/human/npc/proc/witness_crime(datum/crime_report/report)
	if(!has_npc_controller(src))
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


/obj/item/proc/is_scary_weapon() // NPCs don't like seeing scary weapons
	if(item_flags & NEEDS_PERMIT)
		return TRUE
	if(masquerade_violating)
		return TRUE
	return FALSE

/obj/item/gun/ballistic/is_scary_weapon()
	// we check for a serial number so NPCs dont freak out over donksoft foam guns
	// This is kinda mid tho and the lack of a serial number is a terrible check for "scary gun"
	return !!serial_type
	// What i will acctually suggest is removing it entirely in favor of checking for permit or masquerade violating instead.
