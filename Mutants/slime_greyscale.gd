extends Node2D

enum Anim { slime_idle, slime_attack }

@export var animation: Anim = Anim.slime_idle

func _ready() -> void:
	var anim_name := "slime_idle" if animation == Anim.slime_idle else "slime_attack"
	var ap := get_node_or_null("AnimationPlayer")
	if ap:
		ap.play(anim_name)
