/datum/unit_test/subsplat_quirk_sanity

/datum/unit_test/subsplat_quirk_sanity/Run()
	for (var/datum/subsplat/subsplat in assoc_to_values(GLOB.subsplats))
		for (var/quirk_type in subsplat.subsplat_quirks)
			var/datum/quirk/darkpack/quirk = allocate(quirk_type)
			// Prevents quirks from excluding clans that have them added in subsplat_quirks
			TEST_ASSERT(!(subsplat.id in quirk.forbidden_subsplats), "[quirk_type] unnecessarily excludes [subsplat.type] from selection while being in its subsplat_quirks.")
			// Prevents clans from accidentally having both a trait in subsplat_traits and its matching quirk in subsplat_quirks
			TEST_ASSERT(!(quirk.mob_trait in subsplat.subsplat_traits), "[subsplat.type] both adds the trait [quirk.mob_trait] and the quirk [quirk_type] which adds the same trait.")

/datum/unit_test/quirk_mutually_exclusive_include_and_exclude

/datum/unit_test/quirk_mutually_exclusive_include_and_exclude/Run()
	for (var/quirk_type in valid_subtypesof(/datum/quirk/darkpack))
		var/datum/quirk/darkpack/quirk = allocate(quirk_type)
		TEST_ASSERT(!(quirk.allowed_splats && quirk.forbidden_splats), "[quirk_type] both allows and forbids splats when only one or the other should be defined")
		TEST_ASSERT(!(quirk.allowed_subsplats && quirk.forbidden_subsplats), "[quirk_type] both allows and forbids subsplats when only one or the other should be defined")
		TEST_ASSERT(!(quirk.included_disciplines && quirk.excluded_disciplines), "[quirk_type] both includes and excludes disciplines when only one or the other should be defined")

