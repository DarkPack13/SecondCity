/mob/living/basic/death(gibbed)
	. = ..()
	// DEATHWATCH
	if(!(basic_mob_flags & DEL_ON_DEATH) && !gibbed)
		INVOKE_ASYNC(SSdeath_photos, TYPE_PROC_REF(/datum/controller/subsystem/death_photos, take_death_photo), src)
