class_name Cell
extends Panel

var board: Board
var id: int
var neighbors: Array = [null, null]
var is_dot: bool = false
var is_chained: bool = false
var color: Color = Color(1,1,1,0)

@onready var up: TextureRect = $Up
@onready var down: TextureRect = $Down
@onready var left: TextureRect = $Left
@onready var right: TextureRect = $Right
@onready var dot: TextureRect = $Dot

func _ready() -> void:
	if is_dot:
		dot.visible = true
		dot.modulate = color

func _process(_delta: float) -> void:
	up.visible = false
	down.visible = false
	left.visible = false
	right.visible = false
	
	if neighbors[0] != null:
		if not is_dot: color = neighbors[0].color
		if id - board.grid_columns == neighbors[0].id:
			up.modulate = color
			up.visible = true
		elif id + board.grid_columns == neighbors[0].id:
			down.modulate = color
			down.visible = true
		elif id - 1 == neighbors[0].id:
			left.modulate = color
			left.visible = true
		elif id + 1 == neighbors[0].id:
			right.modulate = color
			right.visible = true
	if neighbors[1] != null:
		if id - board.grid_columns == neighbors[1].id:
			up.modulate = color
			up.visible = true
		elif id + board.grid_columns == neighbors[1].id:
			down.modulate = color
			down.visible = true
		elif id - 1 == neighbors[1].id:
			left.modulate = color
			left.visible = true
		elif id + 1 == neighbors[1].id:
			right.modulate = color
			right.visible = true

func is_same_color(cell: Cell) -> bool:
	return cell.color == self.color

func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == 1:
			board.start_pathing(self)
		elif event.is_released() and event.button_index == 1:
			board.end_pathing()

func _on_mouse_entered() -> void:
	board.set_path(self)
