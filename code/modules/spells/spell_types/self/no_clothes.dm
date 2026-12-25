/datum/action/cooldown/spell/no_clothes
	name = "No Clothes!"
	desc = "Permanently frees you from needing robes, hats or foci to cast your spells."
	button_icon_state = "spell_default"

	school = SCHOOL_TRANSMUTATION
	cooldown_time = 5 SECONDS

	invocation = "VESTMENTS BE DAMNED! MY POWER NEEDS NO THREADS!"
	invocation_type = INVOCATION_SHOUT
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC|SPELL_REQUIRES_MIND
	antimagic_flags = MAGIC_RESISTANCE|MAGIC_RESISTANCE_HOLY
	spell_max_level = 1

/datum/action/cooldown/spell/no_clothes/cast(mob/living/cast_on)
	. = ..()
	ADD_TRAIT(cast_on, TRAIT_NO_CASTING_CLOTHES, INNATE_TRAIT)
	to_chat(cast_on, span_notice("You feel your magical power no longer bound to any clothing!"))
	qdel(src)
