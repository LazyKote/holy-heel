extends Control

@export var buttons_array : Array[PanelContainer]
@export var turrets_spots_array: Array[Area2D]
@onready var shop_layer = $".."
@onready var wave_manager = $"../../WavesManager"
@onready var buttons_grid = $Panel/ScrollContainer/VBoxContainer/MarginContainer/TurretBuyGrid
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buttons_update()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_close_pressed() -> void:
	shop_layer.visible = false
	
func buttons_add():
	for i in range(buttons_array):
		var new_button = buttons_grid.get_child(i)
		
	
func buttons_update():
	for i in range(turrets_spots_array.size()):
		buttons_array[i].turret_spot = turrets_spots_array[i]
		print_debug(buttons_array[i].turret_spot.name)

func buy_turret_upgrade():
	var money = wave_manager.how_much_money()
	if money < 10:
		return
	wave_manager.subtract_money(10)
