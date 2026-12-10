/// Catches a minor issue where a clan has a quirk in its subsplat_quirks but the quirk has the clan in its excluded_clans
/datum/unit_test/redundant_quirk_restrictions

/datum/unit_test/redundant_quirk_restrictions/Run()
	// Currently only clans have specific exclusions for quirks
	for (var/datum/subsplat/vampire_clan in GLOB.vampire_clans)
		for (var/datum/quirk/darkpack/quirk in vampire_clan.subsplat_quirks)
			TEST_ASSERT_NULL(locate(vampire_clan.type) in quirk.excluded_clans, "Quirk [quirk.name] unnecessarily excludes vampire clan [vampire_clan] from selection while being in its subsplat_quirks.")
