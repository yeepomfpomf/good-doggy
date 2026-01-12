extends RigidBody3D
class_name Mess


@export var initialVelocity: float = 1
var lastPos: Vector3 = Vector3.ZERO
@export var isRuntimeMess: bool = true


func _ready() -> void:
	if isRuntimeMess:
		visible = false
		process_mode = Node.PROCESS_MODE_DISABLED
	initialVelocity *= mass


func Drop() -> void:
	reparent(get_tree().root.get_child(0))
	var x = randf_range(0.2, 1)
	var y = randf_range(0.2, 1)
	var z = randf_range(0.2, 1)
	global_position += Vector3(x,y,z) #random Offset to stop clipping
	process_mode = Node.PROCESS_MODE_INHERIT
	visible = true
	var dropDir: Vector3 =  (Vector3(randf_range(-1,1), randf_range(-1,1), randf_range(-1,1)) + Vector3.UP).normalized()
	apply_impulse(dropDir * initialVelocity *10)
	await get_tree().create_timer(10).timeout
	freeze = true
