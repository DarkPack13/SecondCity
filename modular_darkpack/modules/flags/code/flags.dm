/obj/structure/sign/flag
	name = "blank flag"
	desc = "The flag of nothing. It has nothing on it. Magnificient."
	custom_materials = null
	buildable_sign = FALSE
	mouse_drag_pointer = MOUSE_ACTIVE_POINTER
	var/item_flag = /obj/item/sign/flag
	var/flag_skin

/obj/structure/sign/flag/wrench_act(mob/living/user, obj/item/wrench/I)
	return

/obj/structure/sign/flag/welder_act(mob/living/user, obj/item/I)
	return

/obj/structure/sign/flag/mouse_drop_dragged(atom/over, mob/user, src_location, over_location, params)
	if(over == user && Adjacent(user))
		if(!item_flag || src.obj_flags & NO_DEBRIS_AFTER_DECONSTRUCTION)
			return
		if(!user.can_perform_action(src, NEED_DEXTERITY))
			return
		user.visible_message(span_notice("[user] grabs and folds \the [src.name]."), span_notice("You grab and fold \the [src.name]."))
		var/obj/item/flag_item = new item_flag(loc)
		TransferComponents(flag_item)
		if(flag_skin)
			var/datum/atom_skin/skin = get_atom_skins()[flag_skin]
			skin.apply(flag_item, user)
		user.put_in_hands(flag_item)
		qdel(src)


/obj/item/sign/flag
	name = "folded blank flag"
	desc = "The folded flag of nothing. It has nothing on it. Beautiful."
	icon_state = "folded_coder"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'
	custom_materials = null
	sign_path = /obj/structure/sign/flag
	is_editable = FALSE

///Since all of the signs rotate themselves on initialisation, this made folded flags look ugly (and more importantly rotated).
///And thus, it gets removed to make them aesthetically pleasing once again.
/obj/item/sign/flag/Initialize(mapload)
	. = ..()
	var/matrix/rotation_reset = matrix()
	rotation_reset.Turn(0)
	transform = rotation_reset

/obj/item/sign/flag/welder_act(mob/living/user, obj/item/I)
	return

// North America

/obj/structure/sign/flag/usa
	name = "flag of the United States"
	desc = "The flag of the United States of America. In God we trust!"
	icon_state = "flag_usa"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/usa, 32)

/obj/structure/sign/flag/california
	name = "flag of California"
	desc = "The flag of the great State of California. Eureka!"
	icon_state = "flag_california"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/california, 32)

/obj/structure/sign/flag/california/rare
	var/always = FALSE

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/california/rare, 32)

/obj/structure/sign/flag/california/rare/Initialize(mapload)
	. = ..()
	if(prob(1) || always)
		name = "flag of New California"
		desc = "The flag of the great State of... has it always looked like that?"
		icon_state = "flag_california_rare"

/obj/structure/sign/flag/mexico
	name = "flag of Mexico"
	desc = "The flag of the United Mexican States."
	icon_state = "flag_mexico"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/mexico, 32)

/obj/structure/sign/flag/elsalvador
	name = "flag of El Salvador"
	desc = "The flag of the Republic of El Salvador. Dios, Unión, Libertad!"
	icon_state = "flag_elsalvador"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/elsalvador, 32)

/obj/structure/sign/flag/honduras
	name = "flag of Honduras"
	desc = "The flag of the Republic of Honduras. Libre, Soberana e Independiente!"
	icon_state = "flag_honduras"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/honduras, 32)

/obj/structure/sign/flag/costarica
	name = "flag of Costa Rica"
	desc = "The flag of the Republic of Costa Rica. ¡Vivan siempre el trabajo y la paz!"
	icon_state = "flag_costarica"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/costarica, 32)

// South America

/obj/structure/sign/flag/brazil
	name = "flag of Brazil"
	desc = "The flag of the Federative Republic of Brazil. Ordem e Progresso!"
	icon_state = "flag_brazil"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/brazil, 32)

// Western Europe

/obj/structure/sign/flag/britain
	name = "flag of Great Britain"
	desc = "The flag of the United Kingdom of Great Britain and Northern Ireland. Dieu et mon droit!"
	icon_state = "flag_britain"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/britain, 32)

/obj/structure/sign/flag/england
	name = "flag of England"
	desc = "The flag of England. God Save the King!"
	icon_state = "flag_england"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/england, 32)

/obj/structure/sign/flag/wales
	name = "flag of Wales"
	desc = "The flag of Wales. Hen Wlad Fy Nhadau!"
	icon_state = "flag_wales"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/wales, 32)

/obj/structure/sign/flag/ireland
	name = "flag of Ireland"
	desc = "The flag of the Republic of Ireland."
	icon_state = "flag_ireland"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/ireland, 32)

/obj/structure/sign/flag/scotland
	name = "flag of Scotland"
	desc = "The flag of Scotland."
	icon_state = "flag_scotland"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/scotland, 32)

/obj/structure/sign/flag/france
	name = "flag of France"
	desc = "The flag of the French Republic. Liberte, egalite, fraternite!"
	icon_state = "flag_france"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/france, 32)

/obj/structure/sign/flag/belgium
	name = "flag of Belgium"
	desc = "The flag of the Kingdom of Belgium."
	icon_state = "flag_belgium"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/belgium, 32)

/obj/structure/sign/flag/netherlands
	name = "flag of the Netherlands"
	desc = "The flag of the Kingdom of the Netherlands."
	icon_state = "flag_netherlands"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/netherlands, 32)

/obj/structure/sign/flag/luxembourg
	name = "flag of Luxembourg"
	desc = "The flag of the Grand Duchy of Luxembourg."
	icon_state = "flag_luxembourg"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/luxembourg, 32)

/obj/structure/sign/flag/germany
	name = "flag of Germany"
	desc = "The flag of the Federal Republic of Germany."
	icon_state = "flag_germany"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/germany, 32)

/obj/structure/sign/flag/austria
	name = "flag of Austria"
	desc = "The flag of the Republic of Austria."
	icon_state = "flag_austria"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/austria, 32)

/obj/structure/sign/flag/switzerland
	name = "flag of Switzerland"
	desc = "The flag of the Swiss Confederation."
	icon_state = "flag_switzerland"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/switzerland, 32)

/obj/structure/sign/flag/czech
	name = "flag of the Czech Republic"
	desc = "The flag of the Czech Republic."
	icon_state = "flag_czech"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/czech, 32)

/obj/structure/sign/flag/iceland
	name = "flag of Iceland"
	desc = "The flag of Iceland."
	icon_state = "flag_iceland"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/iceland, 32)

/obj/structure/sign/flag/sweden
	name = "flag of Sweden"
	desc = "The flag of the Kingdom of Sweden."
	icon_state = "flag_sweden"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/sweden, 32)

/obj/structure/sign/flag/finland
	name = "flag of Finland"
	desc = "The flag of the Republic of Finland."
	icon_state = "flag_finland"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/finland, 32)

/obj/structure/sign/flag/denmark
	name = "flag of Denmark"
	desc = "The flag of the Kingdom of Denmark."
	icon_state = "flag_denmark"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/denmark, 32)

/obj/structure/sign/flag/norway
	name = "flag of Norway"
	desc = "The flag of the Kingdom of Norway."
	icon_state = "flag_norway"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/norway, 32)

/obj/structure/sign/flag/spain
	name = "flag of Spain"
	desc = "The flag of the Kingdom of Spain. Plus ultra!"
	icon_state = "flag_spain"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/spain, 32)

/obj/structure/sign/flag/italy
	name = "flag of Italy"
	desc = "The flag of the Republic of Italy."
	icon_state = "flag_italy"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/italy, 32)

/obj/structure/sign/flag/vatican
	name = "flag of the Vatican"
	desc = "The flag of Vatican City."
	icon_state = "flag_vatican"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/vatican, 32)

// Eastern Europe

/obj/structure/sign/flag/poland
	name = "flag of Poland"
	desc = "The flag of the Republic of Poland."
	icon_state = "flag_poland"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/poland, 32)

/obj/structure/sign/flag/hungary
	name = "flag of Hungary"
	desc = "The flag of Hungary."
	icon_state = "flag_hungary"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/hungary, 32)

/obj/structure/sign/flag/romania
	name = "flag of Romania"
	desc = "The flag of Romania."
	icon_state = "flag_romania"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/romania, 32)

/obj/structure/sign/flag/transylvania
	name = "flag of Transylvania"
	desc = "The flag of Transylvania."
	icon_state = "flag_transylvania"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/transylvania, 32)

/obj/structure/sign/flag/bulgaria
	name = "flag of Bulgaria"
	desc = "The flag of the Republic of Bulgaria."
	icon_state = "flag_bulgaria"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/bulgaria, 32)

/obj/structure/sign/flag/ukraine
	name = "flag of Ukraine"
	desc = "The flag of Ukraine."
	icon_state = "flag_ukraine"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/ukraine, 32)

/obj/structure/sign/flag/lithuania
	name = "flag of Lithuania"
	desc = "The flag of the Republic of Lithuania."
	icon_state = "flag_lithuania"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/lithuania, 32)

/obj/structure/sign/flag/latvia
	name = "flag of Latvia"
	desc = "The flag of the Republic of Latvia."
	icon_state = "flag_latvia"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/latvia, 32)

/obj/structure/sign/flag/estonia
	name = "flag of Estonia"
	desc = "The flag of the Republic of Estonia."
	icon_state = "flag_estonia"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/estonia, 32)

/obj/structure/sign/flag/belarus
	name = "flag of Belarus"
	desc = "The flag of the Republic of Belarus."
	icon_state = "flag_belarus"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/belarus, 32)

/obj/structure/sign/flag/russia
	name = "flag of Russia"
	desc = "The flag of the Russian Federation."
	icon_state = "flag_russia"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/russia, 32)

// Middle East

/obj/structure/sign/flag/turkey
	name = "flag of Turkey"
	desc = "The flag of the Republic of Turkey."
	icon_state = "flag_turkey"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/turkey, 32)

/obj/structure/sign/flag/northcyprus
	name = "flag of Northern Cyprus"
	desc = "The flag of the Republic of Northern Cyprus."
	icon_state = "flag_northcyprus"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/northcyprus, 32)

/obj/structure/sign/flag/cyprus
	name = "flag of Cyprus"
	desc = "The flag of the Republic of Cyprus."
	icon_state = "flag_cyprus"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/cyprus, 32)

/obj/structure/sign/flag/lebanon
	name = "flag of Lebanon"
	desc = "The flag of the Lebanese Republic."
	icon_state = "flag_lebanon"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/lebanon, 32)

// Asia

/obj/structure/sign/flag/china
	name = "flag of China"
	desc = "The flag of the People's Republic of China."
	icon_state = "flag_china"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/china, 32)

/obj/structure/sign/flag/taiwan
	name = "flag of Taiwan"
	desc = "The flag of the Republic of China."
	icon_state = "flag_taiwan"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/taiwan, 32)

/obj/structure/sign/flag/northkorea
	name = "flag of North Korea"
	desc = "The flag of the Democratic People's Republic of Korea."
	icon_state = "flag_northkorea"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/northkorea, 32)

/obj/structure/sign/flag/southkorea
	name = "flag of South Korea"
	desc = "The flag of the Republic of Korea."
	icon_state = "flag_southkorea"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/southkorea, 32)

/obj/structure/sign/flag/japan
	name = "flag of Japan"
	desc = "The flag of the State of Japan."
	icon_state = "flag_japan"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/japan, 32)

/obj/structure/sign/flag/vietnam
	name = "flag of Vietnam"
	desc = "The flag of the Socialist Republic of Vietnam."
	icon_state = "flag_vietnam"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/vietnam, 32)

/obj/structure/sign/flag/tonga
	name = "flag of Tonga"
	desc = "The flag of the Kingdom of Tonga."
	icon_state = "flag_tonga"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/tonga, 32)

// Africa

/obj/structure/sign/flag/gaddafi
	name = "flag of Libya"
	desc = "The flag of the Great Socialist People's Libyan Arab Jamahiriya."
	icon_state = "flag_gaddafi"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/gaddafi, 32)

/obj/structure/sign/flag/liberia
	name = "flag of Liberia"
	desc = "The flag of the Republic of Liberia."
	icon_state = "flag_liberia"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/liberia, 32)

// Historical

/obj/structure/sign/flag/holyromanempire
	name = "flag of the Holy Roman Empire"
	desc = "The flag of the Holy Roman Empire."
	icon_state = "flag_holyromanempire"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/holyromanempire, 32)

/obj/structure/sign/flag/ottoman1453
	name = "flag of the Ottoman Empire"
	desc = "The flag of the Ottoman Empire."
	icon_state = "flag_ottoman1453"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/ottoman1453, 32)

/obj/structure/sign/flag/crimeankhanate
	name = "flag of the Crimean Khanate"
	desc = "The flag of the Crimean Khanate."
	icon_state = "flag_crimeankhanate"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/crimeankhanate, 32)

/obj/structure/sign/flag/ming
	name = "flag of the Ming Dynasty"
	desc = "The flag of the Ming Dynasty."
	icon_state = "flag_ming"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/ming, 32)

/obj/structure/sign/flag/habsburgs
	name = "flag of the Habsburgs"
	desc = "The flag of the Habsburg Monarchy as well as of the Austrian Empire."
	icon_state = "flag_habsburgs"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/habsburgs, 32)

/obj/structure/sign/flag/soviet
	name = "flag of the Soviet Union"
	desc = "The flag of the Union of Socialist Soviet Republics. Workers of the world, unite!"
	icon_state = "flag_soviet"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/soviet, 32)

/obj/structure/sign/flag/yugoslavia
	name = "flag of Yugoslavia"
	desc = "The flag of Yugoslavia."
	icon_state = "flag_yugoslavia"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/yugoslavia, 32)

/obj/structure/sign/flag/anarchy
	name = "anarchist flag"
	desc = "The flag of the anarchist movement."
	icon_state = "flag_anarchy"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/anarchy, 32)

/obj/structure/sign/flag/brujah
	name = "upside down anarchist flag"
	desc = "The flag of the anarchist movement, this one is upside down."
	icon_state = "flag_brujah"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/brujah, 32)

/obj/structure/sign/flag/ancom
	name = "anarchist communism flag"
	desc = "The flag of the anarchist communist movement."
	icon_state = "flag_anarchist_communist"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/ancom, 32)

/obj/structure/sign/flag/ancap
	name = "anarchist capitalism flag"
	desc = "The flag of the anarchist capitalism movement."
	icon_state = "flag_anarchist_capitalist"
	icon = 'modular_darkpack/modules/flags/icons/flags.dmi'

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/flag/ancap, 32)
