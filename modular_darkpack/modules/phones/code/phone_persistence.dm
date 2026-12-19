/obj/item/sim_card/proc/apply_persistent_number(new_number)
	SSphones.assigned_phone_numbers.Remove(src)
	phone_number = new_number
	SSphones.assigned_phone_numbers[src] = new_number

/datum/outfit/job/post_equip(mob/living/carbon/human/user, visuals_only = FALSE)
	. = ..()
	if(visuals_only || !user?.client?.ckey || !user?.client?.prefs)
		return
	var/obj/item/smartphone/phone = locate(/obj/item/smartphone) in user
	if(!phone?.sim_card)
		return
	var/datum/preferences/prefs = user.client.prefs
	if(!prefs.persistent_phone_number)
		prefs.persistent_phone_number = SSphones.generate_persistent_number()
		prefs.save_character()
	else
		SSphones.load_persistent_numbers()
		if(!SSphones.persistent_phone_numbers[prefs.persistent_phone_number])
			SSphones.reserve_persistent_number(prefs.persistent_phone_number)
	phone.sim_card.apply_persistent_number(prefs.persistent_phone_number)
	for(var/list/entry in prefs.persistent_contacts)
		var/datum/phonecontact/contact = new()
		contact.name = entry["name"]
		contact.number = entry["number"]
		phone.contacts += contact
