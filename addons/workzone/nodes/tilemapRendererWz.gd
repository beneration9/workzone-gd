extends Node3D
class_name TilemapRendererWZ

@export var tilemap:TilemapWZ
var shd:Shader = preload("res://ursc/spatial/standard/standard_opaque.gdshader")
var tile:PackedScene = preload("res://addons/workzone/scenes/tile.tscn")

func _ready() -> void:
	if !Engine.is_editor_hint():
		var til = Node3D.new()
		til.name = "Tiles"
		add_child(til)
		var obj = Node3D.new()
		obj.name = "Objects"
		add_child(obj)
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
			get_node("Tiles").add_child(newTile)
		for i in tilemap.objects:
			var newObj = Game.objectSet[tilemap.objects[i].tileIndex]["scene"].instantiate()
			newObj.position = i
			get_node("Objects").add_child(newObj)
			
func newTile(v3:Vector3i, i:int, isObject:bool=false):
	if (!isObject):
		tilemap.tiles[v3] = TileWZ.new()
		tilemap.tiles[v3].tileIndex = i
		var newTile = tile.instantiate()
		var mat = ShaderMaterial.new()
		mat.shader = shd
		mat.set_shader_parameter("albedo_texture", tilemap.tileset.tiles[i])
		newTile.get_node("Cube").set_surface_override_material(0, mat)
		newTile.position = v3
		get_node("Tiles").add_child(newTile)
	else:
		tilemap.objects[v3] = TileWZ.new()
		tilemap.objects[v3].tileIndex = i
		var newObj = Game.objectSet[i]["scene"].instantiate()
		newObj.position = v3
		get_node("Objects").add_child(newObj)
		
	
func removeTile(v3:Vector3i, isObject:bool=false):
	if (!isObject):
		tilemap.tiles.erase(v3)
		for i in get_node("Tiles").get_children():
			if i.position == Vector3(v3):
				i.queue_free()
	else:
		tilemap.objects.erase(v3)
		for i in get_node("Objects").get_children():
			if i.position == Vector3(v3):
				i.queue_free()

func save():
	ResourceSaver.save(tilemap)
