extends Camera2D


var suivre_joueur = true
@onready var joueur = get_parent().get_node("CharacterBody2D")
@export var taille_niveau:int = 3392

# Variables for camera shake on death
var max_shake = 5.0
var shake_fade = 10.0
var shake_strength = 0.0

func _process(delta):
	if suivre_joueur:
		global_position = joueur.global_position
	if Globals.dead:
		shake_strength = max_shake
		Globals.dead = false
	if shake_strength > 0:
		shake_strength = lerp(shake_strength, 0.0, shake_fade * delta)
		offset = Vector2(randf_range(-shake_strength, shake_strength), randf_range(-shake_strength, shake_strength))

# Called when the node enters the scene tree for the first time.
func _ready():
	get_node("../Page1/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page1/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page2/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page2/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page3/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page3/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page4/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page4/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page5/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page5/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page6/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page6/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page7/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page7/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page8/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page8/ToRight2").corps_detecte.connect(_go_right)
	get_node("../Page9/ToRight").corps_detecte.connect(_go_right)
	get_node("../Page9/ToRight2").corps_detecte.connect(_go_right)

func _go_right():
	suivre_joueur = false
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "zoom", Vector2(0.2, 0.2), 1.5)
	tween.tween_property(self, "limit_right", limit_right+taille_niveau+95, 1.5)
	tween.finished.connect(_deuxieme_tween)

func _deuxieme_tween():
	await get_tree().create_timer(0.5).timeout
	var tween2 = create_tween()
	tween2.set_parallel(true)
	tween2.tween_property(self, "zoom", Vector2(0.3, 0.3), 1.5)
	tween2.tween_property(self, "limit_left", limit_left+taille_niveau+95, 1.5)
	await tween2.finished
	suivre_joueur = true
	
	
