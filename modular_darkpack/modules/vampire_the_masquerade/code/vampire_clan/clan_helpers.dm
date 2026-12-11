/proc/get_vampire_clan(clan_identifier)
	RETURN_TYPE(/datum/subsplat/vampire_clan)

	return astype(get_subsplat_singleton(clan_identifier), /datum/subsplat/vampire_clan)

/proc/get_vampire_clans()
	RETURN_TYPE(/list/datum/subsplat/vampire_clan)

	return get_subsplat_group(/datum/subsplat/vampire_clan)

/proc/get_vampire_clan_names()
	RETURN_TYPE(/list)

	return get_subsplat_group_names(/datum/subsplat/vampire_clan)
