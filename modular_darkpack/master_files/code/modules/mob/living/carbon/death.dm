/mob/living/carbon/death(gibbed)
	. = ..()
	// DEATHWATCH
	if(!gibbed && !QDELING(src))
		INVOKE_ASYNC(SSdeath_photos, TYPE_PROC_REF(/datum/controller/subsystem/death_photos, take_death_photo), src)
