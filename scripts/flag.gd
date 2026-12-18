extends Area3D

const WIN_SCENE := "res://scenes/StartMenu.tscn"


func _ready() -> void:
	# Conecta la señal por código para no depender de la conexión en el editor
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		# Diferido: no se puede cambiar de escena en medio de un callback de física
		get_tree().call_deferred("change_scene_to_file", WIN_SCENE)
