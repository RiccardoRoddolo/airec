extends Camera3D

@export var CAMERA_SPEED: float = 25.0
@export var CAMERA_HEIGHT_MIN: float = 5.0
@export var CAMERA_HEIGHT_MAX: float = 50.0
@export var ZOOM_SPEED: float = 100.0
@export var MOUSE_SENSITIVITY : float = 0.2
@export var MIN_ROTATION_Y : float = -60.0
@export var MAX_ROTATION_Y : float = -10.0
@export var STARTING_CAMERA_TILT : float = -30.0

func _ready() -> void:
    rotation_degrees.x = STARTING_CAMERA_TILT
    Global.camera = self

func _process(delta: float) -> void:
    var movement = Vector3.ZERO

    # movement
    if Input.is_action_pressed("forward"):
        movement.z -= 1
    if Input.is_action_pressed("back"):
        movement.z += 1
    if Input.is_action_pressed("left"):
        movement.x -= 1
    if Input.is_action_pressed("right"):
        movement.x += 1
    
    if movement.length() > 0:
        movement = movement.normalized()

    movement = global_transform.basis * movement
    movement.y = 0

    # apply movement based to camera direction
    position += movement * CAMERA_SPEED * delta

    # zoom
    if Input.is_action_just_pressed("scroll_up"):
        position.y -= ZOOM_SPEED * delta
    if Input.is_action_just_pressed("scroll_down"):
        position.y += ZOOM_SPEED * delta

    position.y = clamp(position.y, CAMERA_HEIGHT_MIN, CAMERA_HEIGHT_MAX)

func _input(event: InputEvent) -> void:
    if event.is_action_pressed("rotate_camera"):
        Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
    elif event.is_action_released("rotate_camera"):
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

    # rotate camera if MMB is held    
    if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and event is InputEventMouseMotion:
        rotation_degrees.y -= event.relative.x * MOUSE_SENSITIVITY
        rotation_degrees.x -= event.relative.y * MOUSE_SENSITIVITY

        rotation_degrees.x = clamp(rotation_degrees.x, MIN_ROTATION_Y, MAX_ROTATION_Y)