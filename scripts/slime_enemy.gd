extends CharacterBody2D
@onready var animation_player = $AnimationPlayer
@onready var sprite = $Sprite2D
const SPEED = 40;
var direction: float = 1.0;

func choose(array):
	array.shuffle()
	return array.front();

func _on_timer_timeout():
	$Timer.wait_time = choose([3.0, 4.0, 5.0])
	direction = choose([-1.0, 1.0])
	print(direction)

func _physics_process(delta: float) -> void:
	sprite.flip_h = direction > 0.0
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		velocity.x = direction * SPEED
		animation_player.play("walk")
		
	move_and_slide()
