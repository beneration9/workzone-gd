extends Node3D

@onready var cam : Camera3D = get_viewport().get_camera_3d()
@onready var moveSFX = $Move
@onready var placeSFX = $Place
@onready var errorSFX = $Error
@onready var tileSFX = $Click
@onready var returnSFX = $PressStart
@export var cursor : Node3D
@export var tmpRend : TilemapRendererWZ
@export var tex : TextureRect
var index = 0;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var cr : ColorRect = GlobalCanvasLayer.get_node("Control/ColorRect")
	var tween = get_tree().create_tween()
	tween.tween_property(cr, "color", Color(0.0, 0.0, 0.0, 0.0), 0.4)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("right"):
		cursor.position.x += 1
		moveSFX.play()
	if Input.is_action_just_pressed("left"):
		cursor.position.x -= 1
		moveSFX.play()
	if Input.is_action_just_pressed("up"):
		cursor.position.z -= 1
		moveSFX.play()
	if Input.is_action_just_pressed("down"):
		cursor.position.z += 1
		moveSFX.play()
	if Input.is_action_just_pressed("r2"):
		cursor.position.y += 1
		moveSFX.play()
	if Input.is_action_just_pressed("l2"):
		cursor.position.y -= 1
		moveSFX.play()
	if Input.is_action_just_pressed("x"):
		tmpRend.removeTile(cursor.position)
		tmpRend.newTile(cursor.position, index)
		placeSFX.play()
	if Input.is_action_just_pressed("circle"):
		tmpRend.removeTile(cursor.position)
		errorSFX.play()
	if Input.is_action_just_pressed("select"):
		tmpRend.save()
	if Input.is_action_just_pressed("start"):
		Game.currentTilemap = tmpRend.tilemap
		returnSFX.play()
		Game.transition("res://scenes/game.tscn", Color("FE5B28"))
	if Input.is_action_just_pressed("r"):
		tileSFX.play()
		index += 1
		print(index)
		check_index_validity()
		print(index)
		tex.texture = tmpRend.tilemap.tileset.tiles[index]
	if Input.is_action_just_pressed("l"):
		tileSFX.play()
		index -= 1
		print(index)
		check_index_validity()	
		print(index)
		tex.texture = tmpRend.tilemap.tileset.tiles[index]
	pass
	
func check_index_validity():
	if index > tmpRend.tilemap.tileset.tiles.size()-1:
		index = 0
	if index < 0:
		index = tmpRend.tilemap.tileset.tiles.size()-1
	
