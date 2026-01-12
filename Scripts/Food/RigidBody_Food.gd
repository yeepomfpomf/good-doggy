extends Food
class_name Rigidbody_Food

@export var rigidBody: RigidBody3D
@export var mesh: MeshInstance3D
@export var destroyedMesh: Mesh

var lastPos: Vector3


func _ready() -> void:
	rigidBody.collision_layer = 4

func Death() -> void:
	GainScore()
	playDogEatSound()
	InvertPhysics(false)
	if destroyedMesh != null:
		mesh.mesh = destroyedMesh
		rootNode.reparent(get_tree().root)
		area3d.monitoring = false
	else:
		if messController != null:
			if messController.particles != null:
				if messController.particles.emitting == true:
					messController.particles.death()
		
		rootNode.reparent(get_tree().root.get_child(0))
		await soundPlayer.finished
		rootNode.queue_free()
	
	
		area3d.monitoring = true


func TakeDamage(damage:float) -> void:
	var dir = (lastPos - rigidBody.global_position)
	lastPos = rigidBody.global_position
	
	super.TakeDamage(damage)
	
	rigidBody.apply_impulse(global_position + dir, Vector3(0,1,0))


func InvertPhysics(state: bool) -> void:
	rigidBody.freeze = state
