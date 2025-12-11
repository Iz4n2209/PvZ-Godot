class_name StateMachine extends Node

@onready var controlled_node = self.owner
@export var default_state:StateBase
var current_state:StateBase = null

func _ready() -> void:
	call_deferred("_state_default_start")

func _state_default_start() -> void:
	current_state = default_state
	_state_start()

func change_to(new_state:String) -> void:
	if current_state && current_state.has_method("end"): 
		current_state.end()
	current_state = get_node(new_state)
	_state_start()

func _state_start() -> void:
	prints("StateMachine", controlled_node.name, "start state", current_state.name)
	current_state.controlled_node = controlled_node
	current_state.state_machine = self
	current_state.start()

func _process(delta:float) -> void:
	if current_state && current_state.has_method("on_process"):
		current_state.on_process(delta)
