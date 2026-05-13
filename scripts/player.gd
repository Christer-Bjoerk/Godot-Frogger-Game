extends CharacterBody2D

var direction: Vector2
var speed: int = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	direction = Input.get_vector("left","right","up", "down")
	velocity = direction * speed
	animation()
	move_and_slide()

func animation():
	if direction:
		$AnimatedSprite2D.flip_h = direction.x > 0
		if direction.x != 0:
			$AnimatedSprite2D.play("left")
		else:
			if  direction.y < 0:
				$AnimatedSprite2D.play("up")
			if direction.y > 0:
				$AnimatedSprite2D.play("down")
	else:
		$AnimatedSprite2D.frame = 0
		$AnimatedSprite2D.stop()
