extends Node2D

enum Tagging { CUSTOMER = 1, REGULAR = 2, CAT = 3 }

var Relationships = {
		Violet: {"Relationship": 0, "Order":{chosen_cup: "Small", chosen_flavor: "Vanilla", chosen_temp: "Cold"}},
		Name2: {"Relationship": 0, "Order":{chosen_cup: "Small", chosen_flavor: "Vanilla", chosen_temp: "Cold"}},
		Name3: {"Relationship": 0, "Order":{chosen_cup: "Small", chosen_flavor: "Vanilla", chosen_temp: "Cold"}},
		Name4: {"Relationship": 0, "Order”:{chosen_cup: "Small", chosen_flavor: "Vanilla", chosen_temp: "Cold"}}
	}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func served_coffee():
	print(chosen_cup, chosen_flavor, chosen_temp)
	if current_cup == chosen_cup:
		level_score += 1
	if current_flavor == chosen_flavor:
		level_score += 1
	if current_temp == chosen_temp:
		level_score += 1

	if level_score == 3:
		print(“Perfect score!)

#func _on_button_pressed():
	#get_tree().change_scene_to_file(“Filenamehere’) 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
