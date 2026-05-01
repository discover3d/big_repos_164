extends Camera3D

# Target to follow 
@export var target : Node3D

# Distance between camera and target
@export var distance : Vector3 = Vector3(0, 0, 200.0)

# Speed at which the camera follows the target
@export var follow_speed : float = 5.0


func _process(delta):
	if target:
		# Calculate the desired camera position
		var target_position = target.global_transform.origin + distance
		var current_position = global_transform.origin
		
		# Move the camera towards the target position
		global_transform.origin = current_position.lerp(target_position, follow_speed * delta)
