extends Node2D

@onready var bowl = $FoodBowl
@onready var heart = $cat/heart_bubble
@onready var heart_timer = $heartTimer
@onready var litter_warning = $litter_icon

var happiness = 50

var bowl_textures = [
	preload("res://0-removebg-preview.png"),
	preload("res://25-removebg-preview.png"),
	preload("res://50-removebg-preview.png"),
	preload("res://75-removebg-preview.png"),
	preload("res://100-removebg-preview.png")
]

var litter_icon_textures = [
	preload("res://litter_icon.png"),
	preload("res://litter_icon_urgent.png")
]

var food_level = 4
var litter_level = 0
const MAX_LITTER = 10
const LITTER_WARNING = 5
const LITTER_URGENT = MAX_LITTER

func _ready():
	update_bowl()
	litter_warning.visible = false
	update_bowl()

func update_bowl():
	bowl.texture = bowl_textures[food_level]

func _on_food_timer_timeout():
	if food_level > 0:
		food_level -= 1
		update_bowl()

func _on_food_button_pressed():
	if food_level < 4:
		food_level = 4
		update_bowl()

func _on_heart_timer_timeout() -> void:
	heart.visible = false

func _on_cat_button_pressed():
	if heart.visible:
		return
	happiness += 5
	heart.visible = true
	heart_timer.start()
