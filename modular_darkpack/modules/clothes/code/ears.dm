/obj/item/clothing/ears/darkpack
	abstract_type = /obj/item/clothing/ears/darkpack
	icon = 'modular_darkpack/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_darkpack/modules/clothes/icons/worn.dmi'
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/clothes/icons/clothing_onfloor.dmi')

	custom_price = 10

/obj/item/clothing/ears/darkpack/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 10, "ears", FALSE)
