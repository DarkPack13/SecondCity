/mob/living/carbon/human/npc/shop
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop

/mob/living/carbon/human/npc/bacotell
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/bacotell

/mob/living/carbon/human/npc/bubway
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/bubway

/mob/living/carbon/human/npc/garden
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/garden

/mob/living/carbon/human/npc/gummaguts
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/gummaguts

/mob/living/carbon/human/npc/gunstore
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/gunstore

/mob/living/carbon/human/npc/hardwarestore
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/hardwarestore

/mob/living/carbon/human/npc/campingstore
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/campingstore

/mob/living/carbon/human/npc/pharmacystore
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/pharmacystore

/mob/living/carbon/human/npc/police_armory_guy
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/police_armory_guy

/mob/living/carbon/human/npc/illegal
	ai_controller = /datum/ai_controller/npc/stand_still
	socialrole_type = /datum/socialrole/shop/illegal
	supernatural_knower = TRUE

/mob/living/carbon/human/npc/illegal/Initialize(mapload)
	. = ..()
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY, 0)
