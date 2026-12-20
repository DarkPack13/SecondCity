/obj/item/clothing/head/vampire/santa
	name = "festive hat"
	desc = "Are you guys going caroling?" // https://www.youtube.com/watch?v=ly7b2lvFpBI
	icon_state = "santa_hat"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')

/obj/item/clothing/head/vampire/santa/Initialize(mapload)
	. = ..()
	if(prob(0.1))
		desc = "Are you going cocksucking?"

/obj/item/clothing/head/vampire/elf
	name = "jolly hat"
	desc = "Help me make toys!" // https://www.youtube.com/watch?v=MhbUJJZ2kb8
	#warn desc
	icon_state = "elf_hat"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')


/obj/item/clothing/under/vampire/santa
	name = "festive pants"
	desc = "Jolly fellow."
	gender = PLURAL
	icon_state = "santa_pants"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')

/obj/item/clothing/under/vampire/elf
	name = "jolly suit"
	desc = "Gay people people, tomorrow morning 10 am!"
	icon_state = "elf_suit"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')


/obj/item/clothing/suit/vampire/santa
	name = "festive coat"
	// Winter suggested making this a hammer time but i cant be asked.
	desc = "Christmas! Just a week away!" // https://www.youtube.com/watch?v=tapCjTA2E9Q
	icon_state = "santa_coat"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')


/obj/item/clothing/shoes/vampire/elf
	name = "jolly shoes"
	desc = "You know a strange boston man that really likes these." // TF2 scunt.
	icon_state = "elf_shoes"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')

/obj/item/clothing/shoes/vampire/elf/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/squeak, list('sound/effects/jingle.ogg' = 1), 50, falloff_exponent = 20, step_delay_override = 0)


/obj/item/clothing/mask/vampire/beard
	name = "festive beard"
	desc = "This is for scratching when you can't quite figure something out."
	icon_state = "santa_beard"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')
	custom_materials = list(/datum/material/plastic = SMALL_MATERIAL_AMOUNT)


/obj/item/clothing/ears/darkpack/elf_ears
	name = "elf ears"
	desc = "I'm all ears!"
	icon_state = "elf_ears"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')
	custom_materials = list(/datum/material/plastic = SMALL_MATERIAL_AMOUNT)
	gender = PLURAL

/obj/item/clothing/ears/darkpack/elf_ears/Initialize(mapload)
	. = ..()
	if(prob(50) && (desc != src::desc))
		desc = "Have you heard- Yeah."

/obj/item/clothing/ears/darkpack/elf_ears/visual_equipped(mob/living/carbon/human/user, slot)
	if(istype(user) && (slot & ITEM_SLOT_EARS))
		update_icon(ALL, user)
		user.update_worn_head() //Color might have been changed by update_appearance.
	return ..()

/obj/item/clothing/ears/darkpack/elf_ears/update_icon(updates=ALL, mob/living/carbon/human/user)
	. = ..()
	if(istype(user))
		add_atom_colour(skintone2hex(user.skin_tone), FIXED_COLOUR_PRIORITY)


/obj/item/storage/backpack/santabag
	desc = "Santa uses this to deliver presents to all the nice children in Christmas! Wow, it's pretty big!"
	icon_state = "santa_sack"
	inhand_icon_state = "sant_sack"
	icon = 'modular_darkpack/modules/clothes/icons/christmas.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/christmas_worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/christmas_onfloor.dmi')


/datum/outfit/santa //ho ho ho!
	name = "Santa Claus"

	uniform = /obj/item/clothing/under/vampire/santa
	suit = /obj/item/clothing/suit/vampire/santa
	back = /obj/item/storage/backpack/santabag
	backpack_contents = list(
		/obj/item/gift/anything = 5,
	)
	gloves = null
	head = /obj/item/clothing/head/vampire/santa
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	r_pocket = /obj/item/flashlight

	box = /obj/item/storage/box/survival/engineer

/datum/outfit/mall_santa //ho ho ho!
	name = "Mall Santa"

	uniform = /obj/item/clothing/under/vampire/santa
	suit = /obj/item/clothing/suit/vampire/santa
	back = /obj/item/storage/backpack/santabag
	backpack_contents = list(
		/obj/item/gift/anything = 5,
	)
	mask = /obj/item/clothing/mask/vampire/beard
	head = /obj/item/clothing/head/vampire/santa
	shoes = /obj/item/clothing/shoes/vampire/jackboots

/datum/outfit/santas_helper
	name = "Santa's Helper"

	uniform = /obj/item/clothing/under/vampire/elf
	head = /obj/item/clothing/head/vampire/elf
	shoes = /obj/item/clothing/shoes/vampire/elf
	ears = /obj/item/clothing/ears/darkpack/elf_ears


/datum/loadout_item/head/santa_darkpack
	item_path = /obj/item/clothing/head/vampire/santa
	required_holiday = FESTIVE_SEASON

/datum/loadout_item/head/elf
	item_path = /obj/item/clothing/head/vampire/elf
	required_holiday = FESTIVE_SEASON

/datum/loadout_item/uniform/santa
	item_path = /obj/item/clothing/under/vampire/santa
	required_holiday = FESTIVE_SEASON

/datum/loadout_item/uniform/elf
	item_path = /obj/item/clothing/under/vampire/elf
	required_holiday = FESTIVE_SEASON

/datum/loadout_item/suit/santa
	item_path = /obj/item/clothing/suit/vampire/santa
	required_holiday = FESTIVE_SEASON

/datum/loadout_item/mask/beard
	item_path = /obj/item/clothing/mask/vampire/beard
	required_holiday = FESTIVE_SEASON

/datum/loadout_item/shoes/elf
	item_path = /obj/item/clothing/shoes/vampire/elf
	required_holiday = FESTIVE_SEASON

/datum/loadout_item/pocket_items/elf_ears
	item_path = /obj/item/clothing/ears/darkpack/elf_ears
	required_holiday = FESTIVE_SEASON
