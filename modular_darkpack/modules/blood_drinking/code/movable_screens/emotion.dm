/atom/movable/screen/mood/Click(location, control, params)
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, RIGHT_CLICK))
		if(hud.mymob?.change_emotions())
			return
	return ..()
