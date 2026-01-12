extends Node3D
class_name FOV

var counter: int

@export var timer: Timer
var dog: Player
@export var rayCast: RayCast3D

@export var viewAngle: float

var dogSeconds:int = 0

var visibleTarget: bool = false


func _ready() -> void:
	timer.connect("timeout", FindTargetsWithDelay)
	timer.start()


func _process(_delta: float) -> void:
	rayCast.global_position = global_position


func FindTargetsWithDelay() -> void:
	FindVisibleTargets()


func FindVisibleTargets() -> void:
	visibleTarget = false
	
	var dirToTarget: Vector3 = (dog.global_position - self.global_position).normalized() 
	rayCast.to_local(dirToTarget)
	if rad_to_deg(global_basis.z.angle_to(dirToTarget)) < viewAngle / 2:
		var dstToTarget: float = global_position.distance_to(dog.global_position)
		
		rayCast.target_position = dirToTarget * dstToTarget
		
		if !rayCast.is_colliding():
			dogSeconds += 1
			if dogSeconds >= 10:
				visibleTarget = true
				#print(visibleTarget)
		else:
			dogSeconds = 0
