extends CharacterBody2D

@export var move_speed:float = 80
@export var animator:AnimatedSprite2D	

var is_game_over:bool = false
@export var bullet_scene:PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	if velocity == Vector2.ZERO or is_game_over:
		$RunningSound.stop()
	elif not $RunningSound.playing:
		$RunningSound.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# Monitoring user input 60times per second
	if not is_game_over:
		velocity = Input.get_vector("left","right","up","down") * move_speed
		
		# Character movement
		if velocity == Vector2.ZERO:	#如果向量值为零则播放待机动画
			animator.play("idle")
		else:
			animator.play("move_vertical")	#否则播放移动动画
		#elif velocity.x != 0:
			#animator.play("move_vertical")
		#elif velocity.y != 0:
			#animator.play("move_horizontal")
		move_and_slide()
	if Input.is_action_just_pressed("Fire") and not is_game_over:	#如果按下开火键同时玩家没有死亡则开火
		_fire()

func _game_over() -> void:
	if not is_game_over:
		is_game_over = true		#如果游戏结束
		$GameOverSound.play()
		get_tree().current_scene._show_game_over()
		animator.play("game_over")	#播放结束动画
		$RestartTimer.start()
		#await get_tree().create_timer(3).timeout	#等待三秒以播放死亡动画
		#get_tree().reload_current_scene()	#重载场景
		

func _fire() -> void:
	var bullet_node = bullet_scene.instantiate()	#生成子弹节点
	bullet_node.position = position + Vector2(20,6.5)		#将自身位置赋值给子弹，同时进行微调
	get_tree().current_scene.add_child(bullet_node)		#将子弹节点设置为场景子节点
	$FireSound.play()


func _reload_scene() -> void:
	get_tree().reload_current_scene()
