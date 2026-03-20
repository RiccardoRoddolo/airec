extends Panel

@onready var debug_container = %DebugContainer

var debug_info

func _ready() -> void:
    visible = false

    Global.debug = self

func _input(event: InputEvent) -> void:
    if event.is_action_pressed("debug"):
        visible = !visible

func add_debug_info(title: String, value) -> void:
    debug_info = Label.new()
    debug_container.add_child(debug_info)
    debug_info.name = title
    debug_info.text = debug_info.name + ": " + str(value)