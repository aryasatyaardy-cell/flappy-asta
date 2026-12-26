
extends Node

const icicles_scene = preload("res://chain.tscn")

const SPACING = 450.0
const SPAWN_AHEAD = 1500.0
const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_icicle_x = 900.0
var world_x = 0.0
var icicle_list = []

var score = 0
var game_over = false
var can_restart = false

@onready var Asta = $Asta/Asta
@onready var Border = $Border
@onready var score_label = $UI/ScoreLabel
@onready var PressToJump = $UI/PressToJump


func _ready() -> void: #NEW
	Asta.died.connect(_on_player_died)
	#whenever the player emits "died", run the function at the bottom of this script


func _process(delta: float) -> void:
	# Track world progression
	world_x += 200.0 * delta

	# Move borders alongside the world
	Border.position.x = world_x

	# Hide starting message once Asta starts moving
	if Asta.started and not game_over:
		PressToJump.hide()

	# Spawn icicles ahead
	while next_icicle_x < world_x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING

	# Delete old icicles
	if icicle_list.size() > 0 and icicle_list[0].position.x < world_x - 1000.0:
		icicle_list.pop_front().queue_free()

	# Restart after game over
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()


func spawn_icicles(x: float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))

	icicles.scored.connect(_on_scored)

	add_child(icicles)
	icicle_list.append(icicles)


func _on_scored() -> void:
	score += 1
	score_label.text = str(score)


func _on_player_died() -> void:
	game_over = true
	PressToJump.text = "boohooo, skill issue, womp womp to the wompiest womp\npress space to try again"
	PressToJump.show()
	await get_tree().create_timer(0.5).timeout
	#"await" pauses this function for half a second so you can't instantly restart
	#by accident while you're still spamming the jump button
	can_restart = true
