extends CharacterStreamPlayer
class_name OwnerStreamPlayer

@export var Baffled: Array[Resource]
@export var DogDarnit: Array[Resource]
@export var DoggoSpotted: Array[Resource]
@export var GreetingDog: Array[Resource]
@export var Humming: Array[Resource]
@export var InsaneRambling: Array[Resource]
@export var SeachingTreats: Array[Resource]
@export var Um: Array[Resource]
@export var WhereIsTheDog: Array[Resource]
@export var WhereToNext: Array[Resource]
@export var YouWantATreat: Array[Resource]


func _ready() -> void:
	allPlaylist = [
		Baffled,DogDarnit,DoggoSpotted,GreetingDog,Humming,InsaneRambling,
		SeachingTreats,Um,WhereIsTheDog,WhereToNext,YouWantATreat]
	
	currentPlaylist = getPlaylist(randi_range(0,allPlaylist.size()-1))
	#print(currentPlaylist[0].resource_name)
	loopPlay(2)


func _process(_delta: float) -> void:
	changeSoundState()




func changeSoundState() -> void:
	if looping and playing == false:
		match GameState.state:
			GameState.gameState.LosePhase:
				changeCurrentPlaylist(DogDarnit)
				addToPlaylist(DoggoSpotted)
				playRandom()
			GameState.gameState.DestroyPhase:
				pass
