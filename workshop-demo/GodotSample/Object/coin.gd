extends Node2D

signal collected(score)

func _ready() -> void:
	collected.connect(get_parent().update_score)

func _on_area_2d_body_entered(body: Node2D) -> void:
	collected.emit(1)
	queue_free()
