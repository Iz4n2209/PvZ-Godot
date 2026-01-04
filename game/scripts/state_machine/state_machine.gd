class_name StateMachine extends Node

@onready var controlled_node = self.owner
@export var default_state:StateBase
var current_state:StateBase = null

func _ready() -> void:
	call_deferred("_state_default_start")

## Método para iniciar por defecto
func _state_default_start() -> void:
	current_state = default_state
	_state_start()

## Método para establecer los ajustes necesarios y cambiar de estado
func change_to(new_state:String) -> void:
	current_state = get_node(new_state)
	_state_start()

## Método auxiliar para cambiar de estado tras ajustes
func _state_start() -> void:
	current_state.controlled_node = controlled_node
	current_state.state_machine = self

func _process(delta:float) -> void:
	if current_state && current_state.has_method("on_process"):
		current_state.on_process(delta)
