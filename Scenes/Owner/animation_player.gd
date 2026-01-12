extends AnimationPlayer

@onready var leighton: Owner = $".."

func _ready() -> void:
	play("DogWave")
	await animation_finished
