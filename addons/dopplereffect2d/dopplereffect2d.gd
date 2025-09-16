@tool
extends EditorPlugin


func _enter_tree() -> void:
	add_custom_type("DopplerEffectPlayer", "AudioStreamPlayer2D", preload("res://addons/dopplereffect2d/scripts/DopplerEffectPlayer.gd"), preload("res://addons/dopplereffect2d/DopplerIcon.svg") )
	pass


func _exit_tree() -> void:
	remove_custom_type("DopplerEffectPlayer")
	pass
