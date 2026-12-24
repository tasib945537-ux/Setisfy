extends Node3D

const SAVE_PATH := "user://satisfy_save.cfg"
const WALK_SPEED := 5.2
const JUMP_VELOCITY := 4.5

var player: CharacterBody3D
var camera_pivot: Node3D
var camera: Camera3D
var npc: Node3D
var enemy: CharacterBody3D
var hp := 100
var mana := 60
var xp := 0
var level := 1
var enemy_hp := 45
var enemy_defeated := false
var message_label: Label
var stats_label: Label
var prompt_label: Label
var touch_move := Vector2.ZERO
var touch_forward := false
var touch_back := false
var touch_left := false
var touch_right := false
var attack_requested := false
var magic_requested := false
var interact_requested := false
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

const LOOK_SENSITIVITY := 0.006
const PITCH_SENSITIVITY := 0.004

func _unhandled_input(event: InputEvent) -> void:
	if camera == null or camera_pivot == null:
		return
	var look_delta := Vector2.ZERO
	if event is InputEventScreenDrag:
		look_delta = event.relative
	elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		look_delta = event.relative
	if look_delta.length_squared() > 0.0:
		camera_pivot.rotate_y(-look_delta.x * LOOK_SENSITIVITY)
		camera.rotation.x = clampf(camera.rotation.x - look_delta.y * PITCH_SENSITIVITY, deg_to_rad(-48.0), deg_to_rad(12.0))

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_APPLICATION_PAUSED:
		_save_game()

func _ready() -> void:
	_build_world()
	_build_player()
	_build_npc()
	_build_enemy()
	_build_hud()
	_load_game()
	_update_hud()
	_show_message("Welcome, adventurer! Explore, meet the guide, and test your skills.")

func _build_world() -> void:
	var world_env := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.10, 0.16, 0.24)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.62, 0.70, 0.86)
	env.ambient_light_energy = 0.8
	world_env.environment = env
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52, -28, 0)
	sun.light_energy = 1.15
	add_child(sun)

	_make_box("Meadow", Vector3(0, -0.55, 0), Vector3(48, 1, 48), Color(0.20, 0.39, 0.25), true)
	_make_box("North path", Vector3(0, -0.02, -8), Vector3(5, 0.08, 24), Color(0.48, 0.39, 0.27), false)
	_make_box("Training yard", Vector3(8, -0.01, 1), Vector3(11, 0.1, 10), Color(0.38, 0.34, 0.29), false)
	for i in range(12):
		var x := float((i % 4) * 9 - 14)
		var z := float((i / 4) * 9 - 10)
		_make_tree(Vector3(x, 0, z))

func _make_box(label: String, pos: Vector3, size: Vector3, color: Color, solid: bool) -> Node3D:
	var body: Node3D
	if solid:
		var static_body := StaticBody3D.new()
		body = static_body
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		collision.shape = shape
		static_body.add_child(collision)
	else:
		body = MeshInstance3D.new()
	var mesh_instance: MeshInstance3D
	if solid:
		mesh_instance = MeshInstance3D.new()
		body.add_child(mesh_instance)
	else:
		mesh_instance = body as MeshInstance3D
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.material_override = _material(color)
	body.name = label
	body.position = pos
	add_child(body)
	return body

func _make_tree(pos: Vector3) -> void:
	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.16
	trunk_mesh.bottom_radius = 0.22
	trunk_mesh.height = 1.5
	trunk.mesh = trunk_mesh
	trunk.position = pos + Vector3(0, 0.75, 0)
	trunk.material_override = _material(Color(0.28, 0.18, 0.12))
	add_child(trunk)
	var crown := MeshInstance3D.new()
	var crown_mesh := SphereMesh.new()
	crown_mesh.radius = 0.85
	crown_mesh.height = 1.8
	crown.mesh = crown_mesh
	crown.position = pos + Vector3(0, 2.0, 0)
	crown.material_override = _material(Color(0.12, 0.31, 0.20))
	add_child(crown)

func _material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 1.0
	return mat

func _make_actor(name_text: String, color: Color, pos: Vector3, is_player: bool) -> CharacterBody3D:
	var actor := CharacterBody3D.new()
	actor.name = name_text
	actor.position = pos
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.42
	capsule.height = 1.8
	var collision := CollisionShape3D.new()
	collision.shape = capsule
	actor.add_child(collision)
	var mesh_node := MeshInstance3D.new()
	var capsule_mesh := CapsuleMesh.new()
	capsule_mesh.radius = 0.42
	capsule_mesh.height = 1.8
	mesh_node.mesh = capsule_mesh
	mesh_node.material_override = _material(color)
	actor.add_child(mesh_node)
	add_child(actor)
	return actor

func _build_player() -> void:
	player = _make_actor("Hero", Color(0.22, 0.55, 0.92), Vector3(0, 1.0, 5), true)
	camera_pivot = Node3D.new()
	camera_pivot.position = player.global_position + Vector3(0, 1.45, 0)
	add_child(camera_pivot)
	camera = Camera3D.new()
	camera.position = Vector3(0, 2.0, 6.2)
	camera.rotation_degrees = Vector3(-13, 0, 0)
	camera.current = true
	camera_pivot.add_child(camera)

func _build_npc() -> void:
	npc = _make_actor("VillageGuide", Color(0.88, 0.72, 0.30), Vector3(-3, 0.9, -4), false)
	var tag := Label3D.new()
	tag.text = "MIRA • GUIDE"
	tag.position = Vector3(0, 1.35, 0)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	tag.font_size = 36
	npc.add_child(tag)

func _build_enemy() -> void:
	enemy = _make_actor("TrainingSlime", Color(0.72, 0.20, 0.30), Vector3(8, 0.9, 1), false)
	var tag := Label3D.new()
	tag.text = "TRAINING SLIME"
	tag.position = Vector3(0, 1.25, 0)
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	tag.font_size = 28
	enemy.add_child(tag)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(14, 14)
	panel.custom_minimum_size = Vector2(230, 82)
	layer.add_child(panel)
	var stack := VBoxContainer.new()
	panel.add_child(stack)
	stats_label = Label.new()
	stack.add_child(stats_label)
	prompt_label = Label.new()
	prompt_label.text = "Move: WASD / arrows • Look: drag screen • Space: attack • Q: magic • E: talk"
	stack.add_child(prompt_label)

	message_label = Label.new()
	message_label.position = Vector2(250, 18)
	message_label.size = Vector2(460, 52)
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	layer.add_child(message_label)

	var attack_button := _make_button(layer, "ATTACK", Vector2(-150, -105), Vector2(130, 58))
	attack_button.pressed.connect(func(): attack_requested = true)
	var talk_button := _make_button(layer, "TALK", Vector2(-150, -174), Vector2(130, 58))
	talk_button.pressed.connect(func(): interact_requested = true)
	var magic_button := _make_button(layer, "MAGIC", Vector2(-150, -243), Vector2(130, 58))
	magic_button.pressed.connect(func(): magic_requested = true)
	var forward := _make_button(layer, "▲", Vector2(24, -185), Vector2(66, 58))
	forward.button_down.connect(func(): touch_forward = true)
	forward.button_up.connect(func(): touch_forward = false)
	var back := _make_button(layer, "▼", Vector2(24, -55), Vector2(66, 58))
	back.button_down.connect(func(): touch_back = true)
	back.button_up.connect(func(): touch_back = false)
	var left := _make_button(layer, "◀", Vector2(-48, -120), Vector2(66, 58))
	left.button_down.connect(func(): touch_left = true)
	left.button_up.connect(func(): touch_left = false)
	var right := _make_button(layer, "▶", Vector2(96, -120), Vector2(66, 58))
	right.button_down.connect(func(): touch_right = true)
	right.button_up.connect(func(): touch_right = false)

func _make_button(parent: Node, text_value: String, offset: Vector2, button_size: Vector2) -> Button:
	var button := Button.new()
	button.text = text_value
	button.size = button_size
	button.position = Vector2(get_viewport().get_visible_rect().size.x, get_viewport().get_visible_rect().size.y) + offset
	button.add_theme_font_size_override("font_size", 18)
	parent.add_child(button)
	return button

func _physics_process(delta: float) -> void:
	if player == null:
		return
	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	touch_move = Vector2((1.0 if touch_right else 0.0) - (1.0 if touch_left else 0.0), (1.0 if touch_back else 0.0) - (1.0 if touch_forward else 0.0))
	input_vector += touch_move
	input_vector = input_vector.limit_length()
	var direction := Vector3(input_vector.x, 0, input_vector.y)
	if direction.length() > 0.05:
		var basis := camera.global_transform.basis
		var forward := -basis.z
		var right := basis.x
		var move_dir := (right * direction.x + forward * -direction.z)
		move_dir.y = 0
		move_dir = move_dir.normalized()
		player.velocity.x = move_dir.x * WALK_SPEED
		player.velocity.z = move_dir.z * WALK_SPEED
		player.rotation.y = atan2(-move_dir.x, -move_dir.z)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, WALK_SPEED * 5 * delta)
		player.velocity.z = move_toward(player.velocity.z, 0, WALK_SPEED * 5 * delta)
	if not player.is_on_floor():
		player.velocity.y -= gravity * delta
	else:
		player.velocity.y = 0
	player.move_and_slide()
	if player.global_position.y < -10.0:
		player.global_position = Vector3(0, 1.0, 5)
		player.velocity = Vector3.ZERO
		_show_message("You returned to the safe meadow.")
	if camera_pivot:
		camera_pivot.global_position = player.global_position + Vector3(0, 1.45, 0)
	if Input.is_action_just_pressed("attack") or attack_requested:
		_attack()
		attack_requested = false
	if Input.is_action_just_pressed("magic") or magic_requested:
		_cast_magic()
		magic_requested = false
	if Input.is_action_just_pressed("interact") or interact_requested:
		_interact()
		interact_requested = false
	_update_hud()

func _attack() -> void:
	_damage_enemy(15, "Sword strike", 3.3)

func _cast_magic() -> void:
	if mana < 15:
		_show_message("Not enough mana. Rest and prepare another spell.")
		return
	if enemy == null or not is_instance_valid(enemy) or player.global_position.distance_to(enemy.global_position) > 9.0:
		_show_message("No target in range. Move closer to the training slime.")
		return
	mana -= 15
	_damage_enemy(25, "Arcane bolt", 9.0)
	_save_game()

func _damage_enemy(damage: int, skill_name: String, range_limit: float) -> void:
	if enemy == null or not is_instance_valid(enemy):
		_show_message("The training area is clear.")
		return
	if player.global_position.distance_to(enemy.global_position) <= range_limit:
		enemy_hp = max(enemy_hp - damage, 0)
		_save_game()
		_show_message("%s! Training Slime HP: %d" % [skill_name, enemy_hp])
		if enemy_hp <= 0:
			enemy.queue_free()
			enemy = null
			enemy_defeated = true
			xp += 35
			_check_level()
			_save_game()
			_show_message("Slime defeated! +35 XP. Progress saved.")
	else:
		_show_message("The training slime is out of range.")

func _interact() -> void:
	if npc and player.global_position.distance_to(npc.global_position) < 4.0:
		_show_message("Mira: Welcome to the frontier! Train, earn XP, and explore beyond the meadow.")
	elif enemy and player.global_position.distance_to(enemy.global_position) < 4.0:
		_show_message("Training Slime: A safe target for learning basic combat.")
	else:
		_show_message("No one nearby. Find Mira near the north path.")

func _check_level() -> void:
	while xp >= level * 50:
		xp -= level * 50
		level += 1
		hp = 100
		mana = min(mana + 10, 100)
		_show_message("LEVEL UP! You reached level %d." % level)

func _update_hud() -> void:
	if stats_label:
		stats_label.text = "LEVEL %d   HP %d/100   MP %d/100\nXP %d / %d" % [level, hp, mana, xp, level * 50]

func _show_message(text_value: String) -> void:
	if message_label:
		message_label.text = text_value

func _save_game() -> void:
	var config := ConfigFile.new()
	config.set_value("hero", "xp", xp)
	config.set_value("hero", "level", level)
	config.set_value("hero", "hp", hp)
	config.set_value("hero", "mana", mana)
	config.set_value("world", "enemy_defeated", enemy_defeated)
	config.set_value("world", "enemy_hp", enemy_hp)
	if player and is_instance_valid(player):
		config.set_value("hero", "position", player.global_position)
	var save_error := config.save(SAVE_PATH)
	if save_error != OK:
		push_warning("Could not save game data: %s" % error_string(save_error))

func _load_game() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		xp = clampi(int(config.get_value("hero", "xp", 0)), 0, 999999)
		level = clampi(int(config.get_value("hero", "level", 1)), 1, 1000)
		hp = clampi(int(config.get_value("hero", "hp", 100)), 0, 100)
		mana = clampi(int(config.get_value("hero", "mana", 60)), 0, 100)
		enemy_defeated = bool(config.get_value("world", "enemy_defeated", false))
		enemy_hp = clampi(int(config.get_value("world", "enemy_hp", 45)), 0, 45)
		var saved_position: Variant = config.get_value("hero", "position", player.global_position)
		if saved_position is Vector3 and saved_position.is_finite() and absf(saved_position.x) < 10000.0 and absf(saved_position.y) < 10000.0 and absf(saved_position.z) < 10000.0:
			player.global_position = saved_position
		if enemy_defeated and enemy and is_instance_valid(enemy):
			enemy.queue_free()
			enemy = null
