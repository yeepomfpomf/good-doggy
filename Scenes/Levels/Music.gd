extends AudioStreamPlayer
class_name Music

@export var playlist: Array[Resource]
var currentState: int

func PlaySong(index: int) -> void:
	stream = playlist[index]
	play()


func _ready() -> void:
	currentState = 69

func _process(_delta: float) -> void:
	if currentState != GameState.state:
		changeOnState()
		currentState = GameState.state
	
	if playing == false:
		playing = true


func changeOnState() -> void:
	match GameState.state:
		GameState.gameState.LosePhase:
			PlaySong(1)
		GameState.gameState.WinPhase:
			PlaySong(1)
		GameState.gameState.DestroyPhase:
			PlaySong(2)
		GameState.gameState.TreatPhase:
			PlaySong(0)
		GameState.gameState.PreGamePhase:
			PlaySong(3)
