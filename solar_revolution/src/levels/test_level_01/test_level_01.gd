class_name TestLevel01 extends BaseLevel

@onready var camera: PlayerCamera = $PlayerCamera

func get_unit_spawns () -> Array[UnitSpawn]:
	return []
	
func get_camera () -> PlayerCamera:
	return null
