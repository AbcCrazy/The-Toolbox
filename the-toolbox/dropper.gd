extends Node2D

@export var cooldown = 1.0
var ball = preload("res://ball.tscn")

func _ready() -> void:
	var timer = Timer.new()
	timer.autostart = true
	timer.one_shot = false
	timer.timeout.connect(_on_timer_timeout)
	add_child(timer)
	
func _on_timer_timeout():
	var new_ball = ball.instantiate()
	get_parent().add_child(new_ball)
	pass
