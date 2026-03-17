extends State

func update(delta: float, character) -> void:
	if character.velocity.length() > 0:
		transition.emit("Walking")
