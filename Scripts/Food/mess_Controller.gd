extends Node3D
class_name MessController

@export var soundPlayer: SoundPlayer
@export var messObjectCount: Dictionary[PackedScene, int]
var messObjects: Array[Mess]
var messIndex: int = 0 #reverse order form the dictionary
var messInterval: float
var messVariable: float
@export var randomMess: bool = false

var lastPos: Vector3 = Vector3.ZERO

var particles: messParticles
var particlesReady: bool = false

func _ready() -> void:
	#print(self.get_parent().name)
	for mess in messObjectCount.keys():
		var amount: int = messObjectCount.get(mess)
		for i in range(amount):
			var newMess: Mess = mess.instantiate()
			self.add_child(newMess)
			newMess.global_position = global_position
			
			messObjects.append(newMess)
			messIndex += 1
	#print(get_parent().name, " has ", messIndex, " mess items")
	if randomMess:
		messObjects.shuffle()
	if get_node_or_null("GPUParticles3D"):
		particles = get_node("GPUParticles3D")
		particles.connect("finished", ParticlesFinished)
		particlesReady = true


func _process(_delta: float) -> void:
	lastPos = lastPos - global_position


func DropMess() -> void:
	#print("drop init")
	messObjects[messIndex - 1].Drop()
	messIndex -= 1
	
	if soundPlayer != null:
		soundPlayer.PlayRandomSound()
	
	if particlesReady:
		particles.emitting = true


func messDamage(damage: float) -> void:
	messVariable -= damage
	
	while messVariable <= 0 and messIndex  > 0:
		DropMess()
		messVariable = messVariable + messInterval


func SetMessInterval(health: float) -> void:
	match  messIndex:
		0:
			print("messIndex == 0")
		1:
			messInterval = health
		_:
			messInterval = health / messIndex
	messVariable = messInterval
	#print(self.get_parent().name, " has a messInterval of ", messInterval)


func ParticlesFinished() -> void:
	particlesReady = true
