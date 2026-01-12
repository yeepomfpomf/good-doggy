extends Control
class_name scoreBoard


@onready var label: Label = $Label
@onready var sprite_2d: Sprite2D = $Control/Sprite2D

static var score = 0.0
static var hideControls: bool = false

func _process(_delta: float) -> void:
	label.text = "Score: " + str(score)
	sprite_2d.visible = !hideControls
