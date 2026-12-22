extends Area2D

@onready var door_sprite: AnimatedSprite2D = $door_sprite
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func open() -> void:
	door_sprite.frame = 1
	collision_shape_2d.disabled = false
