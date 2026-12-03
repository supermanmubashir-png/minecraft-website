extends CharacterBody3D
## Multiplayer avatar scaffold. Spawn this scene per peer and assign authority to its peer ID.
@export var move_speed := 5.0
var peer_id := 1
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
	set_multiplayer_authority(peer_id)
	if not is_multiplayer_authority():
		set_physics_process(false)
		set_process_unhandled_input(false)

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority(): return
	if not is_on_floor(): velocity.y -= gravity * delta
	var input_dir := Input.get_vector("move_left","move_right","move_forward","move_back")
	var direction := (transform.basis * Vector3(input_dir.x,0,input_dir.y)).normalized()
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed
	move_and_slide()
	_sync_state.rpc(global_position, rotation)

@rpc("authority","call_remote","unreliable")
func _sync_state(pos: Vector3, rot: Vector3) -> void:
	if is_multiplayer_authority(): return
	global_position = global_position.lerp(pos,0.45)
	rotation = rot
