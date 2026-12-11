extends Control

const SAVE_PATH = "user://records.txt"

@export var main_scene_path: String = "res://Scenes/main.tscn"
@export var results_panel: Control
@export var records_label: Label

func _ready() -> void:
	if results_panel != null:
		results_panel.visible = false

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file(main_scene_path)

func _on_exit_button_pressed() -> void:
	get_tree().quit()

func _on_results_button_pressed() -> void:
	if results_panel != null:
		results_panel.visible = true
	if records_label != null:
		if FileAccess.file_exists(SAVE_PATH):
			var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
			var content = file.get_as_text().strip_edges()
			if content.is_empty():
				records_label.text = "Пока нет сохраненных результатов."
			else:
				records_label.text = content
		else:
			records_label.text = "Пока нет сохраненных результатов."

func _on_close_results_button_pressed() -> void:
	if results_panel != null:
		results_panel.visible = false


func _on_result_button_pressed() -> void:
	_on_results_button_pressed()
	
func _on_clear_results_button_pressed() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		file.store_string("")
	if records_label != null:
		records_label.text = "Пока нет сохраненных результатов."
