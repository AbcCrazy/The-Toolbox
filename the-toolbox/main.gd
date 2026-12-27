extends Control
@onready var why_might_you_be_here_right_now_label: Label = $WhyMightYouBeHereRightNowLabel
@onready var reason_buttons: VBoxContainer = $ReasonButtons


func fade_in(node: Node, duration: float):
	node.visible = false
	node.modulate.a = 0
	var tween = create_tween().set_trans(Tween.TRANS_SINE)
	node.visible = true
	tween.tween_property(node, "modulate:a", 1, duration)
	await tween.finished
	node.modulate.a = 1

func fade_out(node: Node, duration: float):
	node.visible = true
	var tween = create_tween().set_trans(Tween.TRANS_SINE)
	tween.tween_property(node, "modulate:a", 0, duration)
	await tween.finished
	node.modulate.a = 0

func _ready() -> void:
	await fade_in(why_might_you_be_here_right_now_label, 1.0)
	await fade_in(reason_buttons, 1.0)
	pass
