extends Area3D

var ocupado : bool = false
var fila : int
var columna : int

func _ready():
	add_to_group("casilla")
