extends CharacterStreamPlayer
class_name DogStreamPlayer

@export var Growl: Array[Resource]
@export var Whimper: Array[Resource]
@export var Slobber: Array[Resource]
@export var StuckInThroat: Array[Resource]
@export var Slurp: Array[Resource]
@export var Eating: Array[Resource]

enum dogPlaylist {GrowlPL, WhimperPL, SlobberPL, StuckInThroatPL, SlurpPL, EatingPL}



func _ready() -> void:
	allPlaylist = [
		Growl, Whimper, Slobber, StuckInThroat, Slurp, Eating]
	
	currentPlaylist = getPlaylist(randi_range(0,allPlaylist.size()-1))
	looping = true

func _process(_delta: float) -> void:
	changeSoundState()


func changeSoundState() -> void:
	if looping and playing == false:
		match GameState.state:
			GameState.gameState.LosePhase:
				changeCurrentPlaylist(getPlaylist(dogPlaylist.WhimperPL))
				volume_db = 30
				playRandom()
			GameState.gameState.DestroyPhase:
				
				pass
			_:
				pass
