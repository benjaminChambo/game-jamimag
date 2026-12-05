extends CharacterBody2D

var page = 1
var stop = false
# Called when the node enters the scene tree for the first time.
func _ready():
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
	
func _stop():
	stop = true
	page += 1
	await get_tree().create_timer(3.5).timeout
	stop = false


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const MAXIMUM_GRAVITY = 2000

const LIMITE_DASH = 12
const LIMITE_WALL_JUMP = 8

const SPEED = 500.0
const JUMP_VELOCITY = -1000.0

# Gravity - you can get it from project settings or define it here
var gravity = Vector2(0, 2100)

# Other variables you might need
#var air_jumps = 1         # For a double jump
#var current_air_jumps = 0

# Variables for "game feel" techniques (we'll initialize them later)
var coyote_timer = 0.0
const COYOTE_TIME_THRESHOLD = 0.15 # 100 milliseconds of coyote time

#var jump_buffer_timer = 0.0
#const JUMP_BUFFER_TIME_THRESHOLD = 0.1 # 100 milliseconds for jump buffer

# Constantes et variables pour le dash
const DASH_AMT: float = 1000.0
const UP_DASH_AMT: float = 750.0
const DASH_TIME:float = 0.20

var can_dash: bool = true
var is_dashing: bool = false
var dash_dir: Vector2 = Vector2.RIGHT
var dash_timer: float = 0.0 

# Constantes et variables pour le wall jump
const WALL_GRAVITY = 7000.0
const WALL_JUMP_PUSH_FORCE = 700.0
const WALL_JUMP_VELOCITY = -700.0

var wall_coyote = 0.0
const WALL_COYOTE_TIME = 0.1

var wall_jump_lock = 0.0
const WALL_JUMP_LOCK_TIME = 0.3

var look_dir_x = 1
var direction_wall = Input.get_axis("left_q", "right_d")

# Pour anim wall jump
var wall_jump_lock_anim = 0.0
const WALL_JUMP_LOCK_ANIM_TIME = 0.2

func respawn():
	if page == 1:
		self.global_position = Vector2(-236.0, -4202.0)
	elif page == 2:
		self.global_position = Vector2(3070.0, -5354.0)
	elif page == 3:
		self.global_position = Vector2(6709.0, -4270.0)
	elif page == 4:
		self.global_position = Vector2(10079.0, -4270.0)
	elif page == 5:
		self.global_position = Vector2(13603.0, -5605.0)
	elif page == 6:
		self.global_position = Vector2(17128.0, -4270.0)
	elif page == 7:
		self.global_position = Vector2(20584.0, -5366.0)
	elif page == 8:
		self.global_position = Vector2(24090.0, -4275.0)
	elif page == 9:
		self.global_position = Vector2(27564.0, -5645.0)
	elif page == 10:
		self.global_position = Vector2(31168.0, -5678.0)
	elif page == 11:
		self.global_position = Vector2(34556.0, -4406.0)
	elif page == 12:
		self.global_position = Vector2(37993.0, -4399.0)
	elif page == 13:
		self.global_position = Vector2(41456.0, -4345.0)
	elif page == 14:
		self.global_position = Vector2(44988.0, -5294.0)
	elif page == 15:
		self.global_position = Vector2(48487.0, -5480.0)
	elif page == 16:
		self.global_position = Vector2(51913.0, -4325.0)
	elif page == 17:
		self.global_position = Vector2(55393.0, -5156.0)
	elif page == 18:
		self.global_position = Vector2(58911.0, -5157.0)
	else:
		self.global_position = Vector2(62517.0, -4325.0)


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("respawn_r"):
		respawn()
	
	if stop :
		return
	# Get the input direction and handle the movement/deceleration
	var direction = Input.get_axis("left_q", "right_d")
	
	# Flip the sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	# Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			if is_dashing:
				animated_sprite.play("dash")
			else:
				animated_sprite.play("run")
	elif is_on_wall() and page >= LIMITE_WALL_JUMP:
		animated_sprite.play("wall_slide")
	elif wall_coyote > 0.0 or wall_jump_lock_anim > 0.0:
		if Input.is_action_just_pressed("space_jump"):
			if wall_coyote > 0.0:
				wall_jump_lock_anim = WALL_JUMP_LOCK_ANIM_TIME
		elif wall_jump_lock_anim > 0.0:
			animated_sprite.play("wall_jump")
		else:
			animated_sprite.play("jump")
		wall_jump_lock_anim -= delta
	else:
		if is_dashing:
			if Vector2(Input.get_axis("left_q", "right_d"), Input.get_axis("up_z", "down_s")).normalized() == Vector2(0, -1):
				animated_sprite.play("dash_vertical")
			else:
				animated_sprite.play("dash")
		else:
			animated_sprite.play("jump")
	
	# Add the gravity.
	if !is_dashing:
		if !is_on_floor() and is_on_wall() and page >= LIMITE_WALL_JUMP:
			if get_wall_normal().x > 0 and Input.is_action_pressed("left_q"):
				look_dir_x = -1
				wall_coyote = WALL_COYOTE_TIME
				if velocity.y > 0:
					velocity.y = WALL_GRAVITY * delta
				elif velocity.y < MAXIMUM_GRAVITY:
					velocity += gravity * delta
			elif get_wall_normal().x < 0 and Input.is_action_pressed("right_d"):
				look_dir_x = 1
				wall_coyote = WALL_COYOTE_TIME
				if velocity.y > 0:
					velocity.y = WALL_GRAVITY * delta
				elif velocity.y < MAXIMUM_GRAVITY:
					velocity += gravity * delta
			elif velocity.y:
				if velocity.y < MAXIMUM_GRAVITY:
					velocity += gravity * delta
				wall_coyote -= delta
		elif !is_on_floor():
			if velocity.y < MAXIMUM_GRAVITY:
				velocity += gravity * delta
			wall_coyote -= delta
		else:
			wall_coyote -= delta
		
	if is_on_floor():
		if !is_dashing and !can_dash:
			can_dash = true
		
	if !is_dashing:
		# Handle jump.
		if Input.is_action_just_pressed("space_jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
		
		if wall_jump_lock <= 0:
			if direction:
				velocity.x = direction * SPEED
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if Input.is_action_just_pressed("turn_page_p"):
		pass
		
	_dash_logic(delta)
	
	# Coyote on floor mechanic
	if is_on_floor():
		coyote_timer = COYOTE_TIME_THRESHOLD
	else:
		if coyote_timer > 0.0:
			if Input.is_action_just_pressed("space_jump"):
				velocity.y = JUMP_VELOCITY
		coyote_timer -= delta
	
	# Wall jump
	if wall_coyote > 0.0:
		if Input.is_action_just_pressed("space_jump"):
			velocity.y = WALL_JUMP_VELOCITY
			wall_jump_lock = WALL_JUMP_LOCK_TIME
			wall_coyote = 0
	
	if wall_jump_lock > 0.0:
		wall_jump_lock -= delta
		velocity.x = -look_dir_x * WALL_JUMP_PUSH_FORCE

func _dash_logic(delta: float) -> void:

	var input_dir: Vector2 = Vector2(
		Input.get_axis("left_q", "right_d"),
		Input.get_axis("up_z", "down_s")
	).normalized()

	if input_dir.x != 0:
		dash_dir.x = input_dir.x

	if can_dash and Input.is_action_just_pressed("dash_o") and page >= LIMITE_DASH:
		var final_dash_dir: Vector2 = dash_dir
		if input_dir.y != 0 and input_dir.x == 0:
			final_dash_dir.x = 0
		final_dash_dir.y = input_dir.y

		can_dash = false
		is_dashing = true
		dash_timer = DASH_TIME
		
		if final_dash_dir == Vector2(0, -1):
			velocity = final_dash_dir * UP_DASH_AMT
		else:
			velocity = final_dash_dir * DASH_AMT
	if is_dashing:
		dash_timer -= delta
		if dash_timer <= 0.0:
			is_dashing = false

	move_and_slide()
	
func bounce(force: float):
	velocity.y = force
	can_dash = true
