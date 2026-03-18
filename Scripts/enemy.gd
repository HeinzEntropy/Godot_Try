extends Area2D
@export var slime_speed = -100
var is_dead: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if is_dead:
		return
	position += Vector2(slime_speed,0) * delta
	if position.x < -267:
		queue_free()
	


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not is_dead:
		body.game_over()
	pass # Replace with function body.


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullet"):
		$AnimatedSprite2D.play("death")
		# 防止子弹多次被同一只史莱姆清掉
		if not is_dead:
			area.queue_free()
			$DeathSound.play()
		is_dead = true
		
		await get_tree().create_timer(0.6).timeout
		get_tree().current_scene.score += 1
		queue_free()

		
