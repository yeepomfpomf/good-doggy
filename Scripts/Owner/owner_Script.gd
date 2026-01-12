extends Node3D
class_name Owner

@export var speed: float = 10

@export var fov: FOV
@export var dog: Player
@onready var dogCatchSphere: CollisionShape3D = $DogCatch/DogCatchSphere


@export var PathsInOrder: Array[Path3D]
var pathFollowNode: PathFollow3D
var currentPathIndex: int = 0

@export var animating: bool = false
var dogCaught: bool = false
var nextPathReady: bool = true

var counter: float = 0

signal gameOver

func _ready() -> void:
	fov.dog = dog
	call_deferred("changePath", 0)


func _process(delta: float) -> void:
	if dogCaught:
		var vec3Dir = global_position.direction_to(dog.position)
		var dir = Vector3(vec3Dir.x,0,vec3Dir.z)
		global_position += dir * delta * speed
		
	elif !animating:
		pathFollowNode.progress += delta * speed
		IsFinishedPath()
		catchDog()
		
	if counter > 0 and !animating:
		#print(counter)
		counter = 0
		
	elif animating:
		counter += delta


func catchDog() -> void:
	if fov.visibleTarget and dog.biteComponent.isEating:
		
		GameState.state = GameState.gameState.LosePhase
		dogCaught = true
		print("Dog Darn It")
		dogCatchSphere.disabled = false


func changePath(pathIndex: int) -> void:
	#print(pathIndex)
	reparent(PathsInOrder[pathIndex].get_child(0))
	pathFollowNode = PathsInOrder[pathIndex].get_child(0)
	position = Vector3.ZERO
	rotation = Vector3.ZERO
	currentPathIndex = pathIndex
	nextPathReady = false
	await get_tree().create_timer(5).timeout
	ReadyNextPath()

func IsFinishedPath() -> void:
	if nextPathReady:
		if pathFollowNode.progress_ratio == 1.0 and PathsInOrder.size() != currentPathIndex+1:
			changePath(currentPathIndex + 1)
		elif PathsInOrder.size() == currentPathIndex+1:
			GameState.state = GameState.gameState.WinPhase


func ReadyNextPath() -> void:
	nextPathReady = true


func DogCaught(body: Node3D) -> void:
	if body is Player:
		emit_signal("gameOver")
