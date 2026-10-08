extends CharacterBody2D

enum STATE {
	FALL,
	FLOOR,
	JUMP,
	DOUBLE_JUMP,
	FLOAT,
	LEDGE_CLIMB,
	LEDGE_JUMP,
}

var active_state := STATE.FALL

func _physics_process(delta: float) -> void:
	process_state(delta)
	move_and_slide()

#defining player movements and state transitions
func process_state(delta: float) -> void:
	match active_state:
		STATE.FALL:
			pass
