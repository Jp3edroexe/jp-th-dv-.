extends CharacterBody2D
@export var limite_queda: float = 800

const SPEED = 250.0
const JUMP_VELOCITY = -300

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):

	move_and_slide()

	if global_position.y > limite_queda:
		die()
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$JumpSfx.play()

	var direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
		$AnimatedSprite2D.play("run")
		if direction == -1:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		$AnimatedSprite2D.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED / 2)

	if not is_on_floor():
		$AnimatedSprite2D.play("jump")




var respawn_position = Vector2.ZERO
func die():
	Global.gems_collected = 0
	Global.mortes += 1
	get_tree().change_scene_to_file("res://level_1.tscn")
