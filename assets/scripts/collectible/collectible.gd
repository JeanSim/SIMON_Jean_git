class_name Collectible

extends Area2D

signal collectible_collected(value: int)

@export var value := 1;

var time_passed := 0.0
var bob_speed := 5.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_passed += delta
	position.y += sin(time_passed * bob_speed) * 0.2


func _on_body_entered(body: Node2D) -> void:
	if (body is Player):
		collect()
		
func collect() -> void:
	collectible_collected.emit(value)
	self.queue_free()
