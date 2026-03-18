extends CharacterBody2D
@export var move_speed: float = 50
@export var animator: AnimatedSprite2D
@export var is_game_over: bool = false
@export var bullet_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#velocity = Vector2(50, 0)
	pass

func _process(delta: float) -> void:
	if velocity == Vector2.ZERO or is_game_over:
		$RunningSound.stop()
	elif not $RunningSound.playing:
		$RunningSound.play()
		
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# 玩家没死才需要移动
	if not is_game_over:
		# 计算速度
		velocity = move_speed * \
			Input.get_vector("move_left","move_right","move_up","move_down")
		# 速度为零播放待机动画
		if velocity == Vector2.ZERO:
			animator.play("idle")
		# 不为零播放跑步动画
		else:
			if velocity.x < 0:
				animator.flip_h = true
			else:
				animator.flip_h = false
			animator.play("run")
		# 执行运动，速度由CharacterBody2D中的velocity2向量决定
		move_and_slide()


func game_over():
	if not is_game_over:
		is_game_over = true
		animator.play("game_over")
		$GameOverSound.play()
		get_tree().current_scene.show_game_over()
		# 这样地计时器可能会导致场景重载闪烁
		# await get_tree().create_timer(3).timeout
		$RestartTimer.start()
	else:
		pass

func _on_fire() -> void:
	if velocity != Vector2.ZERO || is_game_over:
		return
	
	var bullet_node = bullet_scene.instantiate()
	# 音效
	$FireSound.play()
	
	# 如果玩家面向左边，就让子弹从左边发射
	if animator.flip_h == true:
		bullet_node.bullet_speed *= -1
		# 把位置设置为玩家位置并且添加上一点小小的偏移量使之能够刚好从枪管发射出去
		bullet_node.position = position + Vector2(-6, 6)
	else:
		bullet_node.position = position + Vector2(6, 6)
	get_tree().current_scene.add_child(bullet_node)
	pass # Replace with function body.


func _reload_scene() -> void:
	get_tree().reload_current_scene()
