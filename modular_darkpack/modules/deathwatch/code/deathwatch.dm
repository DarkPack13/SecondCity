// Frankly mostly here as an easy way to test stuff.

/obj/item/death_watch
	name = "memento mortem"
	desc = "\"Remember Death\", when used on a corpse, will go as far back as possible and show their last moments of life."
	icon = 'modular_darkpack/modules/deathwatch/icons/watch.dmi'
	icon_state = "deathwatch"
	inhand_icon_state = "deathwatch"
	lefthand_file = 'modular_darkpack/modules/deathwatch/icons/items_lefthand.dmi'
	righthand_file = 'modular_darkpack/modules/deathwatch/icons/items_righthand.dmi'
	obj_flags = CONDUCTS_ELECTRICITY
	w_class = WEIGHT_CLASS_SMALL
	custom_materials = list(/datum/material/gold = SHEET_MATERIAL_AMOUNT)

/obj/item/death_watch/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(!isliving(interacting_with))
		return NONE
	var/mob/living/living_target = interacting_with
	if(living_target.stat != DEAD)
		living_target.balloon_alert(user, "target not dead!")
		return ITEM_INTERACT_BLOCKING
	if(isnull(living_target.death_photo))
		living_target.balloon_alert(user, "records too far gone!")
		return ITEM_INTERACT_BLOCKING
	print_death_photo(living_target, user)
	return ITEM_INTERACT_SUCCESS

/obj/item/death_watch/proc/print_death_photo(mob/living/dead_person, mob/living/user)
	if(isnull(dead_person) || isnull(user))
		return FALSE
	var/obj/item/photo/shown_photo = new(src, dead_person.death_photo, TRUE, FALSE, FALSE)
	user.playsound_local(src, 'modular_darkpack/modules/deathwatch/sounds/bell.ogg', 40)
	shown_photo.show(user)
	qdel(shown_photo)
