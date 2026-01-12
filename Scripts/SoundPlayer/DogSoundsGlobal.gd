extends Node


const DRINKING_KINDA = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/DrinkingKinda.wav")
const EATTING = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/Eatting.wav")
const JOWL_SMACKING = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/JowlSmacking.wav")
const MMM_YUMMY = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/MmmYummy.wav")
const SLOBBERY_2 = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/Slobbery2.wav")
const SLOBBERY = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/Slobbery.wav")
const SLOBBERY_LIGHT_2 = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/SlobberyLight2.wav")
const SLOBBERY_LIGHT = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/SlobberyLight.wav")
const STUCK_IN_THROAT_TYPE_SOUND = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/StuckInThroatTypeSound.wav")
const VACCUME_SLOBBER = preload("res://Assets/Sounds/VoiceLines/Dog/MidFood/VaccumeSlobber.wav")

enum eatSounds {DRINKING_KINDA,EATTING,JOWL_SMACKING,MMM_YUMMY,SLOBBERY_2,SLOBBERY,
				SLOBBERY_LIGHT_2,SLOBBERY_LIGHT,STUCK_IN_THROAT_TYPE_SOUND,VACCUME_SLOBBER}

func GetSound(enumVar: int) -> Resource:
	print("gettingSound")
	match enumVar:
		0:
			return DRINKING_KINDA
		1:
			return EATTING
		2:
			return JOWL_SMACKING
		3:
			return MMM_YUMMY
		4:
			return SLOBBERY_2
		5:
			return SLOBBERY
		6:
			return SLOBBERY_LIGHT_2
		7:
			return SLOBBERY_LIGHT
		8:
			return STUCK_IN_THROAT_TYPE_SOUND
		9:
			return VACCUME_SLOBBER
		_:
			return EATTING
