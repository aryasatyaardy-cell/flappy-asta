extends Node

@onready var Player = $Asta
@onready var Border = $Border
#"onready" means "wait until the scene has loaded before looking for this node".
#if we didn't, godot would try to find $Player before it exists and get confused

func _process(_delta: float) -> void:
	Border.position.x = Player.position.x
	#move the borders to wherever santa is. the shapes are 3000 pixels wide, so they always cover him!
