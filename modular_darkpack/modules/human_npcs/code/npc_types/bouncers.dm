/mob/living/carbon/human/npc/bouncer
	abstract_type = /mob/living/carbon/human/npc/bouncer
	ai_controller = /datum/ai_controller/npc/stand_still

	supernatural_knower = TRUE

	var/protected_zone_id

/mob/living/carbon/human/npc/bouncer/Initialize(mapload)
	. = ..()
	st_set_stat(STAT_FIREARMS, rand(1, 3))
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY, rand(0, 50)) // Most of them are a bit of a sketchy hire
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_CONFIDENCE, 75)

	if(SSbouncer_barriers.vip_barrier_perms?[protected_zone_id])
		var/datum/vip_barrier_perm/linked_perm = SSbouncer_barriers.vip_barrier_perms[protected_zone_id]
		linked_perm.add_bouncer(src)
		ai_controller?.set_blackboard_key(BB_BOUNCER_LINKED_PERMS, linked_perm)

/mob/living/carbon/human/npc/bouncer/Destroy()
	. = ..()


/mob/living/carbon/human/npc/bouncer/endron
	socialrole_type = /datum/socialrole/bouncer/endron

/mob/living/carbon/human/npc/bouncer/endron/lab
	socialrole_type = /datum/socialrole/bouncer/endron/lab

/mob/living/carbon/human/npc/bouncer/endron/exec
	socialrole_type = /datum/socialrole/bouncer/endron/exec


/mob/living/carbon/human/npc/bouncer/elysium
	socialrole_type = /datum/socialrole/bouncer/elysium
	protected_zone_id = "elysium"

/mob/living/carbon/human/npc/bouncer/elysium/elysium_2
	protected_zone_id = "elysium_2"

/mob/living/carbon/human/npc/bouncer/elysium/stripclub
	protected_zone_id = "elysium_strip"

/mob/living/carbon/human/npc/bouncer/elysium/theatre
	protected_zone_id = "elysium_theatre"

/mob/living/carbon/human/npc/bouncer/elysium/theatre_backdoor
	protected_zone_id = "theatre_backdoor"


/mob/living/carbon/human/npc/bouncer/giovanni
	socialrole_type = /datum/socialrole/bouncer/giovanni
	protected_zone_id = "giovanni"
