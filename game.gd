extends Node

var res : Vector2
var currentTilemap : TilemapWZ
var editMode = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	res = get_viewport().size
	DisplayServer.window_set_size(Vector2i(960, 720))
	pass # Replace with function body.

func transition(file:String, color:Color=Color(1.0, 1.0, 1.0, 1.0)):
	var cr : ColorRect = GlobalCanvasLayer.get_node("Control/ColorRect")
	cr.color = Color(0.0, 0.0, 0.0, 0.0)
	var tween = get_tree().create_tween()
	tween.tween_property(cr, "color", color, 1.5)
	await tween.finished
	get_tree().change_scene_to_file(file)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
