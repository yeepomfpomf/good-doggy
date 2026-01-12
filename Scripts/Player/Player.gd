extends CharacterBody3D
class_name Player

@export var speed := 20.0
@export var acceleration := 5.0
@export var jumpHeight := 10.0

@export var mouse_sensitivity := 10.0

@onready var camera: Node3D = $Camera
@onready var cameraTimer: Timer = $Camera/CameraLockTimer
@onready var audio: DogStreamPlayer = $DogStreamPlayer

@onready var biteComponent: BiteComponent = $BiteComponent
@onready var mesh: Node3D = $Mesh

var lastRotation: Vector3

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_F:
			if event.pressed:
				Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		if event.keycode == KEY_R:
			get_tree().reload_current_scene()
		scoreBoard.hideControls = true
		if GameState.state == GameState.gameState.PreGamePhase:
			GameState.state = GameState.gameState.DestroyPhase

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Quit"):
		get_tree().quit()


func _physics_process(delta: float) -> void:
	#Eating Rotations and early return
	if biteComponent.isEating:
		audio.changeCurrentPlaylist(audio.Growl)
		audio.playRandom()
		#random scalers, 1 big movement is aobut 3000 
		var rotationAmount = Input.get_last_mouse_velocity().x / 10000
		#mesh.rotation.x += rotationAmount / 10
		mesh.rotation.y += rotationAmount
		mesh.rotation.z += rotationAmount / 5
		
		return
	
	#Movement
	var dir: Vector3
	dir.x = Input.get_axis("Left","Right")
	dir.z = Input.get_axis("Forward","Backward")
	dir = dir.normalized().rotated(Vector3.UP, camera.rotation.y)
	
	#jump
	if not is_on_floor():
		velocity += get_gravity() * 0.25
	elif Input.is_action_just_pressed("Jump"):
		velocity.y += jumpHeight
	
	velocity = lerp(velocity, dir * speed, delta * acceleration)
	
	move_and_slide()
	TurnTo(dir)



	#Bite
	if Input.is_action_just_pressed("Bite") and not biteComponent.nearbyFood.is_empty():
		
		biteComponent.GrabFood()
		
		biteComponent.currentFood.FoodReparent(mesh)
		


func TurnTo(direction:Vector3) -> void:
	if direction:
		var yaw = atan2(-direction.x, -direction.z)
		yaw = lerp_angle(rotation.y, yaw, 0.1)
		rotation.y = yaw


func StartedEating() -> void:
	lastRotation = mesh.rotation
	if cameraTimer.time_left > 0:
		await cameraTimer.timeout
	camera.isLocked = true


func FinishedEating() -> void:
	mesh.rotation = lastRotation
	cameraTimer.start()


func CameraLockTimeout() -> void:
	camera.isLocked = false

func getSoundPlayer() -> DogStreamPlayer:
	return get_node_or_null("DogStreamPlayer")
