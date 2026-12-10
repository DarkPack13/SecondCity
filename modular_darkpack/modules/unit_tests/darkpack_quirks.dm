/datum/unit_test/clan_quirk_sanity

/datum/unit_test/clan_quirk_sanity/Run()
	for (var/datum/subsplat/vampire_clan/vampire_clan as anything in assoc_to_values(GLOB.vampire_clans))
		for (var/quirk_type as anything in vampire_clan.subsplat_quirks)
			var/datum/quirk/darkpack/quirk = allocate(quirk_type)
			// Prevents quirks from excluding clans that have them added in subsplat_quirks
			TEST_ASSERT(!(vampire_clan.id in quirk.forbidden_subsplats), "[quirk.type] unnecessarily excludes [vampire_clan.type] from selection while being in its subsplat_quirks.")
			// Prevents clans from accidentally having both a trait in subsplat_traits and its matching quirk in subsplat_quirks
			TEST_ASSERT(!(quirk.mob_trait in vampire_clan.subsplat_traits), "[vampire_clan.type] both adds the trait [quirk.mob_trait] and the quirk [quirk.type] which adds the same trait.")
