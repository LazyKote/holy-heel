extends PanelContainer

var turret_spot : Area2D
@onready var shop_ui = $"../../../../../.."
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_turret_left_center_pressed() -> void:
	if turret_spot.is_occupied == true:
		turret_upgrade()
	else:
		turret_spot.build()

func turret_upgrade():
	shop_ui.buy_turret_upgrade()
	var turret = turret_spot.find_child("Turret*", false, false)
	print_debug(turret_spot.name)
	print_debug(turret.name)
	turret.upgrade()
