/obj/item/sign/flag/nation
	name = /obj/structure/sign/flag/usa::name
	desc = /obj/structure/sign/flag/usa::desc
	icon_state = /obj/structure/sign/flag/usa::icon_state
	sign_path = /obj/structure/sign/flag/usa

/obj/item/sign/flag/nation/setup_reskins()
	AddComponent(/datum/component/reskinable_item, /datum/atom_skin/flag, infinite = TRUE)

/datum/atom_skin/flag
	abstract_type = /datum/atom_skin/flag
	new_icon = 'modular_darkpack/modules/flags/icons/flags.dmi'
	var/wall_flag

/datum/atom_skin/flag/apply(atom/apply_to, mob/user)
	. = ..()
	if(istype(apply_to, /obj/item/sign/flag))
		var/obj/item/sign/flag/flag_item = apply_to
		flag_item.sign_path = wall_flag

/datum/atom_skin/flag/clear_skin(atom/clear_from)
	. = ..()
	if(istype(clear_from, /obj/item/sign/flag))
		var/obj/item/sign/flag/flag_item = clear_from
		flag_item.sign_path = initial(flag_item.sign_path)

#define FLAG_CATEGORY(category, default_flag) \
/obj/item/sign/flag/nation/##category { \
	name = /obj/structure/sign/flag/##default_flag::name; \
	desc = /obj/structure/sign/flag/##default_flag::desc; \
	icon_state = /obj/structure/sign/flag/##default_flag::icon_state; \
	sign_path = /obj/structure/sign/flag/##default_flag; \
} \
/datum/atom_skin/flag/##category { \
	abstract_type = /datum/atom_skin/flag/##category; \
}

#define FLAG_SKIN(category, flag_type, skin_name) \
/obj/structure/sign/flag/##flag_type { \
	item_flag = /obj/item/sign/flag/nation; \
	flag_skin = /datum/atom_skin/flag/##category/##flag_type; \
} \
/datum/atom_skin/flag/##category/##flag_type { \
	preview_name = skin_name; \
	new_name = /obj/structure/sign/flag/##flag_type::name; \
	new_desc = /obj/structure/sign/flag/##flag_type::desc; \
	new_icon_state = /obj/structure/sign/flag/##flag_type::icon_state; \
	wall_flag = /obj/structure/sign/flag/##flag_type; \
}

// Americas
FLAG_CATEGORY(americas, usa)
FLAG_SKIN(americas, usa, "United States")
FLAG_SKIN(americas, california, "California")
FLAG_SKIN(americas, mexico, "Mexico")
FLAG_SKIN(americas, elsalvador, "El Salvador")
FLAG_SKIN(americas, honduras, "Honduras")
FLAG_SKIN(americas, costarica, "Costa Rica")
FLAG_SKIN(americas, brazil, "Brazil")

// Northern Europe
FLAG_CATEGORY(northern_europe, britain)
FLAG_SKIN(northern_europe, britain, "Great Britain")
FLAG_SKIN(northern_europe, england, "England")
FLAG_SKIN(northern_europe, wales, "Wales")
FLAG_SKIN(northern_europe, ireland, "Ireland")
FLAG_SKIN(northern_europe, scotland, "Scotland")
FLAG_SKIN(northern_europe, iceland, "Iceland")
FLAG_SKIN(northern_europe, sweden, "Sweden")
FLAG_SKIN(northern_europe, finland, "Finland")
FLAG_SKIN(northern_europe, denmark, "Denmark")
FLAG_SKIN(northern_europe, norway, "Norway")

// Western Europe
FLAG_CATEGORY(western_europe, france)
FLAG_SKIN(western_europe, france, "France")
FLAG_SKIN(western_europe, belgium, "Belgium")
FLAG_SKIN(western_europe, netherlands, "Netherlands")
FLAG_SKIN(western_europe, luxembourg, "Luxembourg")
FLAG_SKIN(western_europe, germany, "Germany")
FLAG_SKIN(western_europe, austria, "Austria")
FLAG_SKIN(western_europe, switzerland, "Switzerland")
FLAG_SKIN(western_europe, czech, "Czech Republic")
FLAG_SKIN(western_europe, spain, "Spain")
FLAG_SKIN(western_europe, italy, "Italy")
FLAG_SKIN(western_europe, vatican, "Vatican City")

// Eastern Europe
FLAG_CATEGORY(eastern_europe, russia)
FLAG_SKIN(eastern_europe, russia, "Russia")
FLAG_SKIN(eastern_europe, poland, "Poland")
FLAG_SKIN(eastern_europe, hungary, "Hungary")
FLAG_SKIN(eastern_europe, romania, "Romania")
FLAG_SKIN(eastern_europe, transylvania, "Transylvania")
FLAG_SKIN(eastern_europe, bulgaria, "Bulgaria")
FLAG_SKIN(eastern_europe, ukraine, "Ukraine")
FLAG_SKIN(eastern_europe, lithuania, "Lithuania")
FLAG_SKIN(eastern_europe, latvia, "Latvia")
FLAG_SKIN(eastern_europe, estonia, "Estonia")
FLAG_SKIN(eastern_europe, belarus, "Belarus")

// Middle East,and Africa
FLAG_CATEGORY(middle_east_africa, turkey)
FLAG_SKIN(middle_east_africa, turkey, "Turkey")
FLAG_SKIN(middle_east_africa, northcyprus, "Northern Cyprus")
FLAG_SKIN(middle_east_africa, cyprus, "Cyprus")
FLAG_SKIN(middle_east_africa, lebanon, "Lebanon")
FLAG_SKIN(middle_east_africa, gaddafi, "Libya")
FLAG_SKIN(middle_east_africa, liberia, "Liberia")

// Asia and Pacific
FLAG_CATEGORY(asia, china)
FLAG_SKIN(asia, china, "China")
FLAG_SKIN(asia, taiwan, "Taiwan")
FLAG_SKIN(asia, northkorea, "North Korea")
FLAG_SKIN(asia, southkorea, "South Korea")
FLAG_SKIN(asia, japan, "Japan")
FLAG_SKIN(asia, vietnam, "Vietnam")
FLAG_SKIN(asia, tonga, "Tonga")

// Historical
FLAG_CATEGORY(historical, soviet)
FLAG_SKIN(historical, soviet, "Soviet Union")
FLAG_SKIN(historical, holyromanempire, "Holy Roman Empire")
FLAG_SKIN(historical, ottoman1453, "Ottoman Empire")
FLAG_SKIN(historical, crimeankhanate, "Crimean Khanate")
FLAG_SKIN(historical, ming, "Ming Dynasty")
FLAG_SKIN(historical, habsburgs, "Habsburgs")
FLAG_SKIN(historical, yugoslavia, "Yugoslavia")

// Anarchist
FLAG_CATEGORY(anarchist, anarchy)
FLAG_SKIN(anarchist, anarchy, "Anarchist")
FLAG_SKIN(anarchist, brujah, "Upside Down Anarchist")
FLAG_SKIN(anarchist, ancom, "Anarchist Communism")
FLAG_SKIN(anarchist, ancap, "Anarchist Capitalism")

#undef FLAG_CATEGORY
#undef FLAG_SKIN
