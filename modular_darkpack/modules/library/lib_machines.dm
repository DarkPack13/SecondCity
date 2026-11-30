/obj/machinery/computer/libraryconsole
	var/list/search_categories = list(
		DEFAULT_SEARCH_CATAGORY,
		BOOK_CATEGORY_FICTION,
		BOOK_CATEGORY_NONFICTION,
		BOOK_CATEGORY_RELIGION,
		BOOK_CATEGORY_ADULT,
		BOOK_CATEGORY_REFERENCE,
	)
	var/list/upload_categories = list(
		BOOK_CATEGORY_FICTION,
		BOOK_CATEGORY_NONFICTION,
		BOOK_CATEGORY_RELIGION,
		BOOK_CATEGORY_ADULT,
		BOOK_CATEGORY_REFERENCE,
	)

/obj/machinery/computer/libraryconsole/bookmanagement/chantry
	search_categories = list(
		DEFAULT_SEARCH_CATAGORY,
		BOOK_CATEGORY_KINDRED,
		BOOK_CATEGORY_LUPINE,
		BOOK_CATEGORY_KUEIJIN,
	)
	upload_categories = list(
		BOOK_CATEGORY_KINDRED,
		BOOK_CATEGORY_LUPINE,
		BOOK_CATEGORY_KUEIJIN,
	)

/obj/machinery/computer/libraryconsole/bookmanagement/corax
	name = "helios book inventory management console"
	search_categories = list(
		BOOK_CATEGORY_HELIOS,
	)
	upload_categories = list(
		BOOK_CATEGORY_HELIOS,
	)
