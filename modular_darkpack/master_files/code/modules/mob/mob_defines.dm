/mob
	/// Emotion currently felt by the mob (for Auspex auras etc.) // (AS A COLOR... ≧ཀ≦)
	var/current_emotion = "Innocent"
	/// If the mob has emotions and therefore is granted a aura.
	var/has_emotion = FALSE
	/// If we're part of a coterie, this is our coterie datum.
	var/datum/coterie/coterie
