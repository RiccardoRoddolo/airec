extends RayCast3D

func _ready() -> void:
	global.debug.add_debug_info("Selected characters", global.character_selected)

func _physics_process(delta: float) -> void:
	var camera = get_viewport().get_camera_3d()
	var mouse_pos = get_window().get_mouse_position()
	
	var ray_origin = camera.project_ray_origin(mouse_pos)
	var ray_direction = camera.project_ray_normal(mouse_pos)
	
	global_position = ray_origin
	target_position = ray_direction * 100.0

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		force_raycast_update()
		await get_tree().physics_frame
		
		if is_colliding():
			var collider = get_collider()

			if collider is Interactable:
				if collider is PlayableCharacter and collider not in global.character_selected:
					global.character_selected.append(collider)
			else:
				global.character_selected.clear()

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed and global.character_selected.size() > 0:
		var raycast = _get_target_position()

		if raycast:
			for character in global.character_selected:
				character.has_target = true
				character.target_pos = raycast.position

func _get_target_position(ray_collision_mask: int = 0xFFFFFFFF) -> Dictionary:
	var mouse_pos = global.camera.get_viewport().get_mouse_position()
	var ray_origin = global.camera.project_ray_origin(mouse_pos)
	var ray_end = ray_origin + global.camera.project_ray_normal(mouse_pos) * 100.0
	var space_state = global.camera.get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.new()

	query.from = ray_origin
	query.to = ray_end
	query.collision_mask = ray_collision_mask

	var raycast = space_state.intersect_ray(query)

	return raycast
