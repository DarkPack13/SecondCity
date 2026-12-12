/mob/living/carbon/human/proc/handle_overfeeding(mob/living/carbon/human/human_mob)
	human_mob.blood_volume = 0
	if(human_mob.stat != DEAD)
		SEND_SOUND(src, sound('modular_darkpack/modules/deprecated/sounds/feed_failed.ogg', volume = 75))
		to_chat(src, span_warning("This sad sacrifice for your own pleasure affects something deep in your mind."))
		SEND_SIGNAL(src, COMSIG_PATH_HIT, -1, 0, FALSE)
		ai_controller?.set_blackboard_key(BB_LAST_ATTACKER, src)
		human_mob.death()
