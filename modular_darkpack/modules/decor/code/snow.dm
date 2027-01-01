/// In an area or holliday that means its affected by snow.
/proc/is_snowed(atom/checking)
	var/area/my_area = get_area(checking)
	if(istype(my_area))
		if(my_area.force_snow)
			return TRUE
		if(my_area.outdoors && check_holidays(FESTIVE_SEASON))
			return TRUE
	return FALSE


/proc/end_all_snow()
	for(var/atom)
