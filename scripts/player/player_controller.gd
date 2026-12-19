class_name PlayerController
extends CharacterBody3D
## Third-person player movement and orbit camera controller for ADWA.
## Handles camera-relative ground movement, sprinting, jumping, gravity,
## smooth character facing, and mouse-driven third-person camera orbit.

@export_group("Movement")
@export var walk_speed: float = 4.5
@export var sprint_speed: float = 7.0
@export var jump_velocity: float = 4.5
@export var acceleration: float = 28.0
@export var deceleration: float = 34.0
@export var turn_speed: float = 12.0

@export_group("Camera")
@export var mouse_sensitivity: float = 0.0025
@export_range(-80.0, 0.0, 1.0) var min_pitch_deg: float = -40.0
@export_range(0.0, 80.0, 1.0) var max_pitch_deg: float = 60.0
@export var camera_smooth_speed: float = 18.0

@onready var visual_root: Node3D = %VisualRoot
@onready var camera_pivot: Node3D = %CameraPivot
@onready var spring_arm: SpringArm3D = %SpringArm3D
@onready var camera: Camera3D = %Camera3D

var _target_yaw: float = 0.0
var _target_pitch: float = 0.0


func _ready() -> void:
	spring_arm.add_excluded_object(get_rid())
	camera.current = true
	_target_yaw = camera_pivot.rotation.y
	_target_pitch = clampf(
		camera_pivot.rotation.x,
		deg_to_rad(min_pitch_deg),
		deg_to_rad(max_pitch_deg)
	)
	camera_pivot.rotation.x = _target_pitch
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_viewport().set_input_as_handled()
		return

	if event is InputEventMouseButton:
		var mouse_button := event as InputEventMouseButton
		if (
			mouse_button.button_index == MOUSE_BUTTON_LEFT
			and mouse_button.pressed
			and Input.mouse_mode != Input.MOUSE_MODE_CAPTURED
		):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			get_viewport().set_input_as_handled()
		return

	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion := event as InputEventMouseMotion
		_target_yaw -= motion.relative.x * mouse_sensitivity
		_target_pitch = clampf(
			_target_pitch - motion.relative.y * mouse_sensitivity,
			deg_to_rad(min_pitch_deg),
			deg_to_rad(max_pitch_deg)
		)


func _physics_process(delta: float) -> void:
	_update_camera(delta)
	_apply_gravity(delta)
	_handle_jump()
	_handle_movement(delta)
	move_and_slide()


func _update_camera(delta: float) -> void:
	if camera_smooth_speed <= 0.0:
		camera_pivot.rotation.y = _target_yaw
		camera_pivot.rotation.x = _target_pitch
		return

	var weight := minf(1.0, camera_smooth_speed * delta)
	camera_pivot.rotation.y = lerp_angle(camera_pivot.rotation.y, _target_yaw, weight)
	camera_pivot.rotation.x = lerpf(camera_pivot.rotation.x, _target_pitch, weight)


func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta


func _handle_jump() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity


func _handle_movement(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var move_direction := Vector3.ZERO
	if input_dir.length_squared() > 0.0:
		var horizontal_basis := Basis(Vector3.UP, camera_pivot.global_rotation.y)
		move_direction = (horizontal_basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()

	var target_speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var target_velocity := move_direction * target_speed
	var rate := acceleration if move_direction.length_squared() > 0.0 else deceleration

	velocity.x = move_toward(velocity.x, target_velocity.x, rate * delta)
	velocity.z = move_toward(velocity.z, target_velocity.z, rate * delta)

	if move_direction.length_squared() > 0.001:
		var target_yaw := atan2(-move_direction.x, -move_direction.z)
		visual_root.rotation.y = lerp_angle(
			visual_root.rotation.y,
			target_yaw,
			minf(1.0, turn_speed * delta)
		)

