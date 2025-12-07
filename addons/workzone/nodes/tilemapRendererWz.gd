extends Node3D
class_name TilemapRendererWZ

@export var tilemap:TilemapWZ
var shd:Shader = preload("res://ursc/spatial/standard/standard_opaque.gdshader")
var tile:PackedScene = preload("res://addons/workzone/scenes/tile.tscn")

func _ready() -> void:
	if !Engine.is_editor_hint():
		if Game.editMode:
			tilemap = Game.currentTilemap
		else:
			Game.currentTilemap = tilemap
		for i in tilemap.tiles:
			var newTile = tile.instantiate()
			var mat = ShaderMaterial.new()
			mat.shader = shd
			mat.set_shader_parameter("albedo_texture", tilemap.tileset.tiles[tilemap.tiles[i].tileIndex])
			newTile.get_node("Cube").set_surface_override_material(0, mat)
			newTile.position = i
			add_child(newTile)
			
func newTile(v3:Vector3i, i):
	tilemap.tiles[v3] = TileWZ.new()
	tilemap.tiles[v3].tileIndex = i
	var newTile = tile.instantiate()
	var mat = ShaderMaterial.new()
	mat.shader = shd
	mat.set_shader_parameter("albedo_texture", tilemap.tileset.tiles[i])
	newTile.get_node("Cube").set_surface_override_material(0, mat)
	newTile.position = v3
	add_child(newTile)
	
func removeTile(v3:Vector3i):
	tilemap.tiles.erase(v3)
	for i in get_children():
		if i.position == Vector3(v3):
			i.queue_free()

func save():
	ResourceSaver.save(tilemap)
