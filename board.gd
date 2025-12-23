class_name Board
extends Control
#https://www.crazygames.com/game/flow-mania
@onready var grid: GridContainer = $GridContainer
var grid_columns: int = 8
var cell_size: int = 80
var is_pathing: bool = false
var path: Array[Cell]
var connected_dots = []
var dots = [{
	"dot_one": 0,
	"dot_two": 38,
	"color": Color(1.317, 0.488, 0.669)
},
{
	"dot_one": 2,
	"dot_two": 5,
	"color": Color(0.549, 1.27, 0.753)
}
]

func _ready() -> void:
	grid.columns = grid_columns
	grid.set_anchors_preset(Control.PRESET_CENTER)
	for n in (grid_columns * grid_columns):
		var cell: Cell = preload("res://cell.tscn").instantiate()
		cell.board = self
		cell.id = n
		for d in dots:
			if n == d["dot_one"] or n == d["dot_two"]:
				cell.is_dot = true
				cell.color = d["color"]
		grid.add_child(cell)

func start_pathing(cell: Cell) -> void:
	if not cell.is_dot:
		return

	if cell.is_chained:
		for index in range(0, connected_dots.size()):
			if cell.id == connected_dots[index][0].id or cell.id == connected_dots[index][-1].id:
				for c in connected_dots[index]:
					c.neighbors = [null, null]
				connected_dots.remove_at(index)
				break

	is_pathing = true
	set_path(cell)

func end_pathing() -> void:
	if not is_pathing:
		return

	if path[0].is_dot and path[-1].is_dot and path[0].is_same_color(path[-1]):
		path[0].is_chained = true
		path[-1].is_chained = true
		connected_dots.append(path)
	else:
		for p in path:
			p.neighbors = [null, null]

	path = []
	is_pathing = false

func set_path(cell: Cell) -> void:
	if not is_pathing:
		return
	if path.size() > 1:
		if cell.id != path[-1].id + 1 and cell.id != path[-1].id - 1 and cell.id != path[-1].id + grid_columns and cell.id != path[-1].id - grid_columns:
			return
	
	if cell_exists_in_connected_dots(cell):
		return

	var index: int = path.find_custom(func(cell_in_array): return cell_in_array.id == cell.id)
	if index == -1 and path.size() > 1 and path[-1].is_dot:
		return

	if index != -1:
		for i in range(index, path.size()):
			path[i].neighbors = [null, null]
		path.resize(index+1)
		path[index-1].neighbors[1] = cell
		cell.neighbors[0] = path[index-1]
	else:
		if path.size() > 0:
			path[-1].neighbors[1] = cell
			cell.neighbors[0] = path[-1]
		path.append(cell)

func cell_exists_in_connected_dots(cell: Cell) -> bool:
	for c in connected_dots:
		var index: int = c.find_custom(func(cell_in_array): return cell_in_array.id == cell.id)
		return index != -1
	return false
