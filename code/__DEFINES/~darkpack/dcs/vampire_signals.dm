// This is the signals file for every signal vampire related in WOD13
// New signals related to vampires and things vampires do should be defined here


/// HUMANITY
/// From /mob/living/adjust_humanity(): (/mob/living/source, humanity_change)
#define COMSIG_LIVING_CHANGING_HUMANITY "living_changing_humanity"
	/// Prevents Humanity from being changed
	#define BLOCK_HUMANITY_CHANGE (1<<0)
/// From /mob/living/adjust_humanity(): (/mob/living/source, humanity_change)
#define COMSIG_LIVING_CHANGED_HUMANITY "living_changed_humanity"


///called in bloodsucking.dm at the end of /mob/living/carbon/human/proc/drinksomeblood
#define COMSIG_MOB_VAMPIRE_SUCKED "mob_vampire_sucked"
	///vampire suck resisted
	#define COMPONENT_RESIST_VAMPIRE_KISS (1<<0)


///baali demons have touched the target, time to apply the effect from daimonion 4
#define COMSIG_BAALI_DEMON_REACHED_TARGET "baali_demon_reached_target"
