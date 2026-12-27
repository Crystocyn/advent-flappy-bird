extends Node2D

signal scored
#this one tells the main scene "santa made it through the gap!"
var _has_scored := false

func _on_score_zone_body_entered(body: Node2D) -> void:
	if _has_scored:
		return
	if body.name == "Player":
		_has_scored = true
		scored.emit()
