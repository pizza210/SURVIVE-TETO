extends Area2D

@export var amount = 1

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.get_node("Health").heal(amount)
		$PickSound.play()
		await $PickSound.finished
		queue_free()
		
func _on_timer_timeout() -> void:
	queue_free()
	
