class_name MainGame extends Node

@onready var systems: Node = %Systems

var _current_level: BaseLevel = null

var _levels: Dictionary [String, String] = {
	"test_level_01": "uid://bwu742hxpf3yd"
}

# World Roots
@onready var level_root: Node2D = %LevelRoot
@onready var entity_root: Node2D = %EntityRoot
@onready var effect_root: Node2D = %EffectRoot

# UI Roots
@onready var hud_root: Control = %HudRoot
@onready var pause_root: Control = %PauseRoot
@onready var transition_root: Control = %TransitionRoot
@onready var debug_root: Control = %DebugRoot

func _ready() -> void:
	load_level("test_level_01")

func load_level (level_name: String):
	_deferred_load_level.call_deferred(level_name)

func quit_game () -> void:
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
	get_tree().quit()

func _deferred_load_level (level_name: String) -> void:
	if _current_level != null:
		_current_level.queue_free()
		_current_level = null
	
	await get_tree().process_frame
	
	var new_level_packed: PackedScene = ResourceLoader.load(_levels[level_name], "PackedScene") as PackedScene
	
	if not is_instance_valid(new_level_packed):
		push_error("Could not load level as a packed scene: " + level_name + ": " + _levels[level_name])
		
		# FUTURE (main menu): Should have a fall back scene
		return
	
	_current_level = new_level_packed.instantiate() as BaseLevel
	
	if not is_instance_valid(_current_level):
		push_error("Loaded level is not of type BaseLevel or DNE")
		
		# FUTURE (main menu): Should have a fall back scene
		return
	
	level_root.add_child(_current_level)
	
	await get_tree().process_frame
	
	# Do all stuff that needs to happen after the level has fully processed.
	# I.E. place units at their spawn points
