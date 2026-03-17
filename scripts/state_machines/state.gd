class_name State
extends Node

signal transition(new_state: StringName)

func enter(character) -> void:
    pass

func exit(character) -> void:
    pass

func update(delta: float, character) -> void:
    pass

func physics_update(delta: float, character) -> void:
    pass