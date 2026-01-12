extends GPUParticles3D
class_name messParticles

@onready var timer: Timer = $Timer
@export var instanced: bool = false

func _ready() -> void:
	timer.wait_time = lifetime
	if instanced:
		emitting = true

func death() -> void:
	timer.start()
	reparent(get_tree().root.get_child(0))
	print("awaiting")
	await timer.timeout
	print("awaited")
	queue_free()
