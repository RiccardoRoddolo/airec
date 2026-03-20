extends Control

@onready var inventory = $Inventory

func _ready():
    Signals.toggle_inventory.connect(_on_toggle_inventory)

func _on_toggle_inventory():
    inventory.visible = !inventory.visible