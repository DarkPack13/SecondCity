/mob/living/carbon/human/npc/bouncer

	//Assigns an ID to NPCs that guard certain doors, must match a barrier's ID
	var/protected_zone_id = "test"

	var/list/denial_phrases = list("I HAVE NO DENIAL PHRASE")
	var/list/entry_phrases = list("I HAVE NO ENTRY PHRASE")
	var/list/police_block_phrases = list("I HAVE NO POLICE BAN PHRASE")
	var/list/block_phrases = list("I HAVE NO BLOCK PHRASE")

	staying = TRUE

	var/left_home_at = 0
	var/walk_home_timer = 2 MINUTES
	var/warp_home_timer = 30 SECONDS


	var/datum/vip_barrier_perm/linked_perm = null

/mob/living/carbon/human/npc/bouncer/Initialize(mapload)
	.=..()

	RegisterSignal(src, COMSIG_MOVABLE_MOVED, PROC_REF(yearn_for_home))
	RegisterSignal(src, COMSIG_MOB_STATCHANGE, PROC_REF(stat_change_process_is_guarding))

	if(SSbouncer_barriers.vip_barrier_perms?[protected_zone_id])
		linked_perm = SSbouncer_barriers.vip_barrier_perms[protected_zone_id]
		linked_perm.add_bouncer(src)
	else if(mapload && SSbouncer_barriers.initialized)
		CRASH("A Bouncer was created for vip_barrier_perms that were not loaded!")

/mob/living/carbon/human/npc/bouncer/Destroy()
	if(linked_perm)
		linked_perm.linked_bouncers -= src
		linked_perm = null

	return ..()

