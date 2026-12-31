/datum/quirk/darkpack/cawcaphony
	name = "Cawcaphony"
	desc = {"You have a particular ability remain articulate in your avian form.
			Quite able to form full sentences with the common languages even if they
			still have some corvid quality to them."}
	ttrpg_sources = list(/datum/source_book/homebrew = WE_MADE_IT_UP)
	value = 3
	mob_trait = TRAIT_CAWCAPHONY
	gain_text = span_notice("Your corvid mimicry has been honed — now able to form complex sentences.")
	lose_text = span_notice("You lose your honed corvid mimicry.")
	allowed_splats = list(SPLAT_CORAX)
	icon = FA_ICON_CROW
	// Lessens the penalties of a Corax's Corvid-tongue
