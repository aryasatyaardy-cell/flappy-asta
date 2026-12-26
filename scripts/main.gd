extends Node

const icicles_scene = preload("res://chain.tscn")
#loading our icicles scene so we can make copies of it

const SPACING = 450.0
#how far apart each pair of icicles is

const SPAWN_AHEAD = 1500.0
#how far in front of santa we create icicles

const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0
#the lowest and highest the centre of the gap can be.

var next_icicle_x = 900.0
#where the very first pair goes

var world_x = 0.0
#tracks how far the world has moved

var icicle_list = []
#all the icicles that currently exist, oldest first

@onready var player = $Asta
@onready var borders = $Border

func _process(delta: float) -> void:
	#track world progression
	world_x += 200.0 * delta

	#move borders alongside the world
	borders.position.x = world_x

	#keep creating icicles until we've got enough in front
	while next_icicle_x < world_x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING

	#delete the oldest icicles once they're way behind
	if icicle_list.size() > 0 and icicle_list[0].position.x < world_x - 1000.0:
		icicle_list.pop_front().queue_free()

func spawn_icicles(x: float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	add_child(icicles)
	icicle_list.append(icicles)
