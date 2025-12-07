extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var cr : ColorRect = GlobalCanvasLayer.get_node("Control/ColorRect")
	var tween = get_tree().create_tween()
	tween.tween_property(cr, "color", Color(0.0, 0.0, 0.0, 0.0), 0.4)
	Game.editMode = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("select"):
		$Nmpunlock.play()
		Game.transition("res://scenes/edit_mode.tscn", Color("FE5B28"))
	pass
