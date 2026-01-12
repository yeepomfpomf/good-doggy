class_name Food extends Node3D


var soundPlayer: SoundPlayer

enum eatSounds {DRINKING_KINDA,EATTING,JOWL_SMACKING,MMM_YUMMY,SLOBBERY_2,SLOBBERY,
				SLOBBERY_LIGHT_2,SLOBBERY_LIGHT,STUCK_IN_THROAT_TYPE_SOUND,VACCUME_SLOBBER, random}
@export var eatSound: eatSounds = eatSounds.random

@export var area3d: Area3D
@export var rootNode: Node3D

@export var scoreAmount: float = 100
@export var health:float = 100
signal OnDeath

@export var messController: MessController


func _ready() -> void:
	soundPlayer = SoundPlayer.new()
	add_child(soundPlayer)
	soundPlayer.volume_db = 30
	
	area3d.connect("area_entered", _on_area_3d_area_entered)
	area3d.connect("area_exited", _on_area_3d_area_exited)
	area3d.collision_layer = 3
	area3d.collision_mask = 2
	
	if messController != null:
		messController.SetMessInterval(health)
	
	var staticCols: Array[Node] = find_children("", "StaticBody3D", true, false)
	if staticCols.size() != 0:
		var staticColision: StaticBody3D = staticCols[0] as StaticBody3D 
		staticColision.collision_layer = 4

func TakeDamage(damage:float) -> void:
	health -= damage
	if messController != null:
		messController.messDamage(damage)
	
	if health <= 0:
		emit_signal("OnDeath")
		area3d.monitoring = false
		Death()


func Death() -> void:
	GainScore()
	playDogEatSound()
	#print(self.name + " has been consumed")
	if messController != null:
		if messController.particles != null:
			messController.particles.death()
	rootNode.visible = false
	rootNode.reparent(get_tree().root.get_child(0))
	await soundPlayer.finished
	rootNode.queue_free()


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.has_method("GetFood"):
		area.GetFood(self)

func _on_area_3d_area_exited(area: Area3D) -> void:
	if area.has_method("ForgetFood"):
		area.ForgetFood(self)


func FoodReparent(newParent: Node3D) -> void:
	rootNode.reparent(newParent)


func GainScore() -> void:
	if GameState.state != 2 and GameState.state != 3:
		scoreBoard.score += scoreAmount

func playDogEatSound() -> void:
	if eatSound != eatSounds.random:
		soundPlayer.stream = DogSoundsGlobal.GetSound(eatSound)
	else:
		soundPlayer.stream = DogSoundsGlobal.GetSound(randi_range(0,eatSounds.size()-2))
	soundPlayer.playing = true
