extends RigidBody2D

var forward_thrust = 50000;
var backward_thrust = 10000;
var left_thrust = 10000;
var right_thrust = 10000;

var spin_torque = 1000000;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


	

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("move_forward"):
		var forward_thrust_vector = -transform.y * forward_thrust * delta
		apply_central_force(forward_thrust_vector)
	
	if Input.is_action_pressed("move_backward"):
		var backward_thrust_vector = transform.y * backward_thrust * delta
		apply_central_force(backward_thrust_vector)
	
	if Input.is_action_pressed("move_left"):
		var left_thrust_vector = -transform.x * left_thrust * delta
		apply_central_force(left_thrust_vector)
	
	if Input.is_action_pressed("move_right"):
		var right_thrust_vector = transform.x * right_thrust * delta
		apply_central_force(right_thrust_vector)
	
	if Input.is_action_pressed("rotate_left"):
		apply_torque(-spin_torque * delta)
		
	if Input.is_action_pressed("rotate_right"):
		apply_torque(spin_torque * delta)
