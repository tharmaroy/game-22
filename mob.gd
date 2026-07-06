extends RigidBody2D
var min_maxspeed = 150
var max_maxspeed = 250

# Called when the node enters the scene tree for the first time.
func _ready():
	# ส่วนสุ่มอนิเมชันที่คุณทำไว้ (ถูกต้องแล้ว)
	var mob_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	$AnimatedSprite2D.animation = mob_types.pick_random()
	$AnimatedSprite2D.play()

	# --- เพิ่มโค้ดส่วนนี้เข้าไป ---
	
	# ปิดแรงโน้มถ่วงผ่านโค้ด (ถ้าไม่ได้ปรับใน Inspector)
	gravity_scale = 0 
	
	# สุ่มความเร็วจากค่า min และ max ที่ตั้งไว้
	var random_speed = randi_range(min_maxspeed, max_maxspeed)
	
	# สั่งให้พุ่งไปข้างหน้า (Vector2.RIGHT คือแกน X) ด้วยความเร็วที่สุ่มได้
	# ถ้าคุณหมุนตัวมัน (rotation) มันก็จะพุ่งไปตามทิศที่หมุน
	linear_velocity = Vector2.RIGHT.rotated(rotation) * random_speed


func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
