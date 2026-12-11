/datum/preference/choiced/subsplat/vampire_clan
	savefile_key = "vampire_clan"
	main_feature_name = "Clan"

	subsplat_type = /datum/subsplat/vampire_clan

/datum/preference/choiced/subsplat/vampire_clan/icon_for(value)
	return uni_icon('modular_darkpack/modules/vampire_the_masquerade/icons/vampire_clans.dmi', get_vampire_clan(value).icon)

/*
/datum/preference/choiced/subsplat/vampire_clan/compile_constant_data()
	var/list/data = ..()
	var/list/names_to_key = list()
	for(var/datum/subsplat/vampire_clan/clan in get_vampire_clans())
		names_to_key[clan.name] = clan.id
	data["names_to_key"] = names_to_key
	return data
*/
