extends Area3D
class_name StopPoint

@export var timeToWait: float = 1.0
@onready var mesh_instance_3d: MeshInstance3D = $MeshInstance3D


func _ready() -> void:
	mesh_instance_3d.visible = false
	scale = Vector3(0.1,0.1,0.1)


func _on_body_entered(body: Node3D) -> void:
	#print(name, " entered")
	var leighton: Owner = body.get_parent()
	leighton.animating = true
	await get_tree().create_timer(timeToWait).timeout
	#print(name, " exited")
	leighton.animating = false
	queue_free()
