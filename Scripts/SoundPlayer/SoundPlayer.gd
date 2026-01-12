extends AudioStreamPlayer3D
class_name SoundPlayer

@export var sounds: Array[Resource]


func PlayRandomSound() -> void:
	pitch_scale = randf_range(0.9,1.1)
	stream = sounds.get(randi_range(0,sounds.size()-1))
	playing = true
