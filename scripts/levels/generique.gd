extends Node2D
var showvar = false
@onready var musique = $End
@onready var noir = $CanvasLayer/ColorRect
@onready var message = $CanvasLayer/TexteFin
@onready var credits = $CanvasLayer/Crédits
var generique_lance = false
var stop = false
var page = 1
@onready
var map_1 = $TML_froid
var currentTile = 1
var sfx_number = 1

func _stop():
	stop = true
	page += 1
	await get_tree().create_timer(3.5).timeout
	stop = false

func _ready():
	hide()
	noir.color.a = 0.0
	message.modulate.a = 0.0
	credits.modulate.a = 0.0
	message.text = "Vous avez tourné la page."
	credits.text = ""
	$ZoneFin.corps_detecte.connect(_show)
	get_node("../Page1/ToRight").corps_detecte.connect(_stop)
	get_node("../Page1/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page2/ToRight").corps_detecte.connect(_stop)
	get_node("../Page2/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page3/ToRight").corps_detecte.connect(_stop)
	get_node("../Page3/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page4/ToRight").corps_detecte.connect(_stop)
	get_node("../Page4/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page5/ToRight").corps_detecte.connect(_stop)
	get_node("../Page5/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page6/ToRight").corps_detecte.connect(_stop)
	get_node("../Page6/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page7/ToRight").corps_detecte.connect(_stop)
	get_node("../Page7/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page8/ToRight").corps_detecte.connect(_stop)
	get_node("../Page8/ToRight2").corps_detecte.connect(_stop)
	get_node("../Page9/ToRight").corps_detecte.connect(_stop)
	get_node("../Page9/ToRight2").corps_detecte.connect(_stop)

func _show ():
	showvar = true

func _process(_delta):
	if stop:
		return
		
	if Input.is_key_pressed(KEY_Y) and not generique_lance and showvar:
		generique_lance = true
		lancer_generique()
		
		
	if Input.is_action_just_pressed("turn_page_p") and not showvar:
		if sfx_number == 1:
			$PageTurnSFX.play()
		if sfx_number == 2:
			$PageTurnSFX2.play()
		if sfx_number == 3:
			$PageTurnSFX3.play()
		if sfx_number == 4:
			$PageTurnSFX4.play()
		if sfx_number == 5:
			$PageTurnSFX5.play()
		if sfx_number == 6:
			$PageTurnSFX6.play()
		sfx_number = randi_range(1,6)
		
		hide_all()
		
		if currentTile == 1:
			currentTile = 2
			map_1.set_enabled(false)
			if page == 1 or page == 2:
				get_node("../Page1/TML_chaud/FondChaud1").show()
			elif page == 3 or page == 4:
				get_node("../Page2/TML_chaud/FondChaud2").show()
			elif page == 5 or page == 6:
				get_node("../Page3/TML_chaud/FondChaud3").show()
			elif page == 7 or page == 8:
				get_node("../Page4/TML_chaud/FondChaud4").show()
			elif page == 9 or page == 10:
				get_node("../Page5/TML_chaud/FondChaud5").show()
			elif page == 11 or page == 12:
				get_node("../Page6/TML_chaud/FondChaud6").show()
			elif page == 13 or page == 14:
				get_node("../Page7/TML_chaud/FondChaud7").show()
			elif page == 15 or page == 16:
				get_node("../Page8/TML_chaud/FondChaud8").show()
			elif page == 17 or page == 18:
				get_node("../Page9/TML_chaud/FondChaud9").show()
		elif currentTile == 2:
			currentTile = 1
			map_1.set_enabled(true)
			if page == 1:
				get_node("../Page1/TML_froid/FondFroid1").show()
			elif page == 2 or page == 3:
				get_node("../Page2/TML_froid/FondFroid2").show()
			elif page == 4 or page == 5:
				get_node("../Page3/TML_froid/FondFroid3").show()
			elif page == 6 or page == 7:
				get_node("../Page4/TML_froid/FondFroid4").show()
			elif page == 8 or page == 9:
				get_node("../Page5/TML_froid/FondFroid5").show()
			elif page == 10 or page == 11:
				get_node("../Page6/TML_froid/FondFroid6").show()
			elif page == 12 or page == 13:
				get_node("../Page7/TML_froid/FondFroid7").show()
			elif page == 14 or page == 15:
				get_node("../Page8/TML_froid/FondFroid8").show()
			elif page == 16 or page == 17:
				get_node("../Page9/TML_froid/FondFroid9").show()
			elif page == 18 or page == 19:
				get_node("../PageFin/TML_froid/FondFroidFin").show()
				
func hide_all():
	get_node("../Page1/TML_chaud/FondChaud1").hide()
	get_node("../Page1/TML_froid/FondFroid1").hide()
	get_node("../Page2/TML_chaud/FondChaud2").hide()
	get_node("../Page2/TML_froid/FondFroid2").hide()
	get_node("../Page3/TML_chaud/FondChaud3").hide()
	get_node("../Page3/TML_froid/FondFroid3").hide()
	get_node("../Page4/TML_chaud/FondChaud4").hide()
	get_node("../Page4/TML_froid/FondFroid4").hide()
	get_node("../Page5/TML_chaud/FondChaud5").hide()
	get_node("../Page5/TML_froid/FondFroid5").hide()
	get_node("../Page6/TML_chaud/FondChaud6").hide()
	get_node("../Page6/TML_froid/FondFroid6").hide()
	get_node("../Page7/TML_chaud/FondChaud7").hide()
	get_node("../Page7/TML_froid/FondFroid7").hide()
	get_node("../Page8/TML_chaud/FondChaud8").hide()
	get_node("../Page8/TML_froid/FondFroid8").hide()
	get_node("../Page9/TML_chaud/FondChaud9").hide()
	get_node("../Page9/TML_froid/FondFroid9").hide()
	get_node("../PageFin/TML_froid/FondFroidFin").hide()

func lancer_generique():
	# La musique démarre doucement
	musique.volume_db = -40
	musique.play()
	
	var tween_musique = create_tween()
	tween_musique.tween_property(musique, "volume_db", 0.0, 5.0)

	# Le jeu disparaît progressivement dans le noir
	await get_tree().create_timer(3.0).timeout

	var tween_noir = create_tween()
	tween_noir.tween_property(noir, "color:a", 1.0, 2.5)
	await tween_noir.finished

	# Apparition du message final
	var tween_message = create_tween()
	tween_message.tween_property(message, "modulate:a", 1.0, 2.0)
	await tween_message.finished

	await get_tree().create_timer(3.0).timeout

	# Le message disparaît
	var tween_disparition = create_tween()
	tween_disparition.tween_property(message, "modulate:a", 0.0, 2.0)
	await tween_disparition.finished

	# Apparition des crédits
	var textes = [
		"[center][font_size=80]Merci d'avoir joué.[/font_size][/center]",
		"[center][font_size=80]Réalisation[/font_size]\n\nJoachim\nBenjamin\nCameron\nNathan[/center]",
		"[center][font_size=80]Graphismes[/font_size]\n\nPierre\nJoachim\nAdrien\nCamille[/center]",
		"[center][font_size=80]Level designer[/font_size]\n\nBenjamin[/center]",
		"[center][font_size=80]Musique[/font_size]\n\nLoïc[/center]",
]

	for phrase in textes:
		credits.text = phrase
		credits.modulate.a = 0.0

		var tween = create_tween()
		tween.tween_property(credits, "modulate:a", 1.0, 1.0)
		await tween.finished

		await get_tree().create_timer(2.0).timeout

		var tween2 = create_tween()
		tween2.tween_property(credits, "modulate:a", 0.0, 1.0)
		await tween2.finished

		await get_tree().create_timer(0.4).timeout


func _on_end_finished() -> void:
	get_tree().quit() # Ferme le jeu lorsque l'audio "End" est terminé
