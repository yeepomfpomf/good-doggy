extends Area3D
class_name AudioPoint

enum playlistNames {Baffled,DogDarnit,DoggoSpotted,GreetingDog,Humming,InsaneRambling,SeachingTreats,Um,WhereIsTheDog,WhereToNext,YouWantATreat}
@export var playlist: playlistNames

@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D

func _ready() -> void:
	mesh_instance_3d.visible = false


func _process(_delta: float) -> void:
	if GameState.state == GameState.gameState.LosePhase:
		queue_free()


func _on_body_entered(body: Node3D) -> void:
	var audioPlayer: OwnerStreamPlayer = body.get_parent().get_node_or_null("OwnerStreamPlayer")
	audioPlayer.changeCurrentPlaylist(audioPlayer.getPlaylist(playlist))
	audioPlayer.playRandom()
	queue_free()
