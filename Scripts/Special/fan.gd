extends Area2D
@export var Push_intensity = 2500
@onready var particles_2d: CPUParticles2D = $CPUParticles2D
@export_enum("Up", "Down", "Left", "Right") var direction := 0
func get_push_direction() -> Vector2:
	match direction:
		0:return Vector2.UP
		1: return Vector2.DOWN
		2: return Vector2.LEFT
		3: return Vector2.RIGHT
	return Vector2.UP
	
var bodies_inside: Array[RigidBody2D]=[]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	particles_2d.gravity = get_push_direction()*980


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	for body in bodies_inside:
		if body.freeze:
			continue
		body.apply_central_force(get_push_direction()*Push_intensity)
	#print(bodies_inside)




func _on_body_entered(body: Node) -> void:
	if body is RigidBody2D and not body in bodies_inside:
		bodies_inside.append(body)



func _on_body_exited(body: Node) -> void:
	bodies_inside.erase(body)
