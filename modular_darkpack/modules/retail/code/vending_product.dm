/datum/data/vending_product/New(name, path, price, amount = -1, max_amount = -1, chance = 100)
	src.name = name
	src.product_path = path
	src.price = price
	src.max_amount = max_amount

	var/obj/item/item = product_path
	if(!item)
		CRASH("Retail product equipment path of [product_path] is not a valid path!")

	if(!name)
		src.name = item::name

	if(!price)
		src.price = item.custom_price || item.custom_premium_price

	if(chance == 100)
		src.amount = amount
	else
		if(prob(chance))
			src.amount = rand(1, amount)
		else
			src.amount = 0
