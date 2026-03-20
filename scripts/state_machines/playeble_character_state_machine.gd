class_name PlayableCharacterStateMachine
extends Node

@export var CURRENT_STATE: State

var CHARACTER: PlayableCharacter

var states = {}

func _ready():
	CHARACTER = get_parent() as PlayableCharacter

	for child in get_children():
		if child is State:
			states[child.name] = child
			child.transition.connect(_on_state_transition)
		else:
			push_warning("Child node '%s' is not a State." % child.name)

	CURRENT_STATE.enter(CHARACTER)
	Global.debug.add_debug_info("Current State", CURRENT_STATE.name)

func _process(delta: float) -> void:
	CURRENT_STATE.update(delta, CHARACTER)

func _physics_process(delta: float) -> void:
	CURRENT_STATE.physics_update(delta, CHARACTER)

func _on_state_transition(new_state: StringName) -> void:
	var next_state = states.get(new_state)
	
	if next_state != null:
		if next_state != CURRENT_STATE:
			CURRENT_STATE.exit(CHARACTER)
			CURRENT_STATE = next_state
			CURRENT_STATE.enter(CHARACTER)
	else:
		push_warning("State '%s' does not exist." % new_state)
