class_name PlayerCamera extends Camera2D

var can_move: bool = true

var _inputs: Dictionary[String, Vector2] = {
	"move_camera_up": Vector2.UP,
	"move_camera_left": Vector2.LEFT,
	"move_camera_down": Vector2.DOWN,
	"move_camera_right": Vector2.RIGHT
}

func _ready() -> void:
	position = position.snapped(Vector2.ONE * Globals.tile_size)
	position += Vector2.ONE * Globals.tile_size / 2
	
func _unhandled_input(event: InputEvent) -> void:
	if can_move:
		for dir: String in _inputs.keys():
			if event.is_action_pressed(dir):
				_move(_inputs[dir])

func _move (dir: Vector2):
	position += dir * Globals.tile_size
