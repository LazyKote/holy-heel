class_name Monster extends Area2D

@onready var anim = $AnimatedSprite2D
@onready var death_sound = $AudioStreamPlayer2D
@onready var health_bar = $HealthBar

signal attack
signal monster_died

@export var max_health : int
var health : int
var is_dead: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = max_health
	health_bar.max_value = max_health
	health_bar.value = max_health

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	#if body.is_in_group("player"):
		#emit_signal("attack")
	if is_dead:
		return
		
	if body is Player:
		anim.play("attack")
		body.kill()
	
	if body.is_in_group("bullet"):
		var damage_taken = body.damage
		monster_got_hit(damage_taken)
		body.queue_free()


func monster_got_hit(damage):
	if is_dead:
		return
	health -=damage
	health_bar.value -=damage
	anim.play("attack")
	if health <=0:
		monster_diying()

func monster_diying():
	is_dead = true
	health_bar.visible = false
	death_sound.play()
	emit_signal("monster_died")
	anim.play("death")
	await anim.animation_finished
	queue_free()
