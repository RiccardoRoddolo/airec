class_name PlayableCharacter
extends Interactable

@onready var nav_agent: NavigationAgent3D = $NavAgent

@export var character_data: CharacterData
@export var SPEED := 5.0

var has_target := false
var target_pos: Vector3

func _ready():
	position = Vector3(0, 0.5, 0)

func _physics_process(delta: float) -> void:
	if has_target:
		nav_agent.target_position = target_pos

		var next_path_position := nav_agent.get_next_path_position()
		var direction := global_position.direction_to(next_path_position)

		velocity = direction * SPEED

		if nav_agent.is_navigation_finished():
			has_target = false
			velocity = Vector3.ZERO

		var ROTATION_SPEED := 4
		var target_rotation := direction.signed_angle_to(Vector3.MODEL_FRONT, Vector3.DOWN)

		if abs(target_rotation - rotation.y) > deg_to_rad(60):
			ROTATION_SPEED = 20

		rotation.y = move_toward(rotation.y, target_rotation, ROTATION_SPEED * delta)

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		Signals.toggle_inventory.emit()