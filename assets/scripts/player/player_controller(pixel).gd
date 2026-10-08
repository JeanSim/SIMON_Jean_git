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

func _ready() -> void:
	switch_state(active_state)

func _physics_process(delta: float) -> void:
	process_state(delta)
	move_and_slide()

func switch_state(to_state: STATE) -> void:
	active_state = to_state
	
	## state specific things that need to run only once upon entering a new state
	match active_state:
		STATE.FALL:
			pass

#defining player movements and state transitions
func process_state(delta: float) -> void:
	match active_state:
		STATE.FALL:
			pass
