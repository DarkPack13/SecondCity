/turf/open
	/// How much fuel this open turf provides to turf fires
	var/flammability = 0.2 // TURF_FIRE
	var/obj/effect/abstract/turf_fire/turf_fire // TURF_FIRE

	var/snow_overlay // DECOR

/turf/open/Initialize(mapload)
	. = ..()
	// DECOR
	if(mapload && snow_overlay && is_snowed(src))
		new snow_overlay(src) // MERRRRRRRRRRY CHRISTMAS
