extends Node3D

@onready var player: CharacterBody3D = $".."

var isLocked: bool = false

func _process(_delta: float) -> void:
	position = player.position

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and not isLocked:
		
		rotation.x += -event.relative.y * player.mouse_sensitivity * 0.00025
		rotation.y += -event.relative.x * player.mouse_sensitivity * 0.0005
		self.rotation_degrees.x = clamp(self.rotation_degrees.x, -40, 30.0)
