/mob/living/simple_animal/death(gibbed)
	. = ..()
	// DEATHWATCH
	if(!del_on_death && !gibbed)
		INVOKE_ASYNC(SSdeath_photos, TYPE_PROC_REF(/datum/controller/subsystem/death_photos, take_death_photo), src)
