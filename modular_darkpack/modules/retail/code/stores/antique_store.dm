/obj/structure/retail/antique
	desc = "A store where antique weapons are sold. Fedoras not included."
	products_list = list(
		new /datum/data/vending_product("katana", /obj/item/katana/vamp),
		new /datum/data/vending_product("rapier", /obj/item/storage/belt/sheath/vamp/rapier),
		new /datum/data/vending_product("spear", /obj/item/darkpack/spear),
		new /datum/data/vending_product("sabre", /obj/item/storage/belt/sheath/vamp/sabre),
		new /datum/data/vending_product("longsword", /obj/item/storage/belt/sheath/vamp/sword),
		new /datum/data/vending_product("whip", /obj/item/melee/curator_whip, 300),
		new /datum/data/vending_product("crossbow", /obj/item/gun/ballistic/shotgun/toy/crossbow/vampire, 1500),
		new /datum/data/vending_product("bolts", /obj/item/ammo_box/darkpack/arrows, 600),
		new /datum/data/vending_product("iron bolts", /obj/item/ammo_box/darkpack/arrows/iron, 500, amount = 10, chance = 50),
		new /datum/data/vending_product("buckler", /obj/item/shield/buckler, 300),
		new /datum/data/vending_product("kite shield", /obj/item/shield/kite, 700),
		new /datum/data/vending_product("roman shield", /obj/item/shield/roman, 1000),
		new /datum/data/vending_product("roman helmet", /obj/item/clothing/head/helmet/roman, 500),
		new /datum/data/vending_product("gold doubloon", /obj/item/coin/gold/doubloon, 100),
		new /datum/data/vending_product("silver doubloon", /obj/item/coin/silver/doubloon, 50),
		new /datum/data/vending_product("two-headed coin", /obj/item/coin/twoheaded, 100),
		new /datum/data/vending_product("iron longsword", /obj/item/claymore/longsword/iron, 2000, amount = 7, chance = 50),
		new /datum/data/vending_product("silver spear", /obj/item/darkpack/spear/silver, 3000, amount = 3, chance = 25),
		new /datum/data/vending_product("golden spear", /obj/item/darkpack/spear/gold, 10000, amount = 1, chance = 15),	//Gold is expensive
		new /datum/data/vending_product("silver knife", /obj/item/knife/vamp/silver, 300),
		new /datum/data/vending_product("golden knife", /obj/item/knife/vamp/gold, 850, amount = 5, chance = 20),
		new /datum/data/vending_product("crown", /obj/item/clothing/head/costume/crown, 3000),
		new /datum/data/vending_product("fancy crown", /obj/item/clothing/head/costume/crown/fancy, 9000)
	)
