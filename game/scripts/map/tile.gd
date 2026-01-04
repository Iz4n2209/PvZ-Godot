extends Area3D

var taken : bool = false
var row : int
var col : int

func _ready():
	add_to_group("casilla")
