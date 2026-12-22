extends Node2D

var total_collectible: int = 0
var collectible_collected: int = 0

@onready var collectibles: Node2D = $Collectibles
@onready var exit_door: Area2D = $exit_door/Area2D



func _ready() -> void:
	# Finding every collectible and connecting them to the door
	for collectible in collectibles.get_children():
		if collectible is Collectible:
			total_collectible += 1
			collectible.collectible_collected.connect(_on_collectible_collected)

func _on_collectible_collected(value: int) -> void:
	collectible_collected += value
	if collectible_collected >= total_collectible:
		exit_door.open()
