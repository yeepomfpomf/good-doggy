class_name BiteComponent extends Node3D

var currentFood:Food
var nearbyFood: Array[Food]

var isEating:bool = false
var lastDir := 0.0

@onready var shakeTimer: Timer = $ShakeTimer
signal startedEating
signal finishedEating

func GrabFood() -> void:
	currentFood = GetClosestFood()
	print(currentFood.name, " has been grabbed")
	currentFood.rootNode.global_position = global_position
	
	currentFood.connect("OnDeath", OnConsume)
	if currentFood.has_method("InvertPhysics"):
		currentFood.InvertPhysics(true)
	
	isEating = true
	lastDir = 0.0
	emit_signal("startedEating")


func _process(_delta: float) -> void:
	if isEating:
		var shakeAmount:float = Input.get_last_mouse_velocity().x / 1000
		if lastDir < 0 and shakeAmount < 0 or lastDir > 0 and shakeAmount > 0:
			shakeAmount *= 0.01
		if shakeTimer.is_stopped():
			currentFood.TakeDamage(absf(shakeAmount))
			lastDir = shakeAmount
			#print(shakeAmount)
			shakeTimer.start()


func OnConsume() -> void:
	isEating = false
	emit_signal("finishedEating")


func GetClosestFood() -> Food:
	#get closest food\
	var closestFood: Food = nearbyFood[0]
	for food in nearbyFood:
		if food.global_position.distance_squared_to(self.global_position) < closestFood.global_position.distance_squared_to(self.global_position):
			closestFood = food
	ForgetFood(closestFood)
	return closestFood


func GetFood(food:Food) -> void:
	nearbyFood.append(food)
	#print(food)

func ForgetFood(food:Food) -> void:
	nearbyFood.erase(food)
