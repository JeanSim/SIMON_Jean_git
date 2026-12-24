extends Node2D

var total_collectible: int = 0
var collectible_collected: int = 0

@onready var collectibles: Node2D = $Collectibles
@onready var exit_door: Area2D = $exit_door/Area2D

@onready var collectible_counter: CanvasLayer = $"../CollectibleCounter"

func _ready() -> void:
	exit_door.door_entered.connect(_on_door_entered)

	# Finding every collectible and connecting them to the door
	for collectible in collectibles.get_children():
		if collectible is Collectible:
			total_collectible += 1
			collectible.collectible_collected.connect(_on_collectible_collected)

	collectible_counter.update_counter(collectible_collected, total_collectible)
	
func _on_collectible_collected(value: int) -> void:
	collectible_collected += value
	collectible_counter.update_counter(collectible_collected, total_collectible)
	if collectible_collected >= total_collectible:
		exit_door.open()

func _on_door_entered() -> void:
	get_tree().change_scene_to_file("res://assets/scenes/mainMenu.tscn")
