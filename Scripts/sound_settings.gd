extends Control

func _on_back_button_pressed() -> void:
	queue_free()

func _ready() -> void:
	configurar_slider($CenterContainer/Panel/GridContainer/GeralSlider, "Master")
	configurar_slider($CenterContainer/Panel/GridContainer/SoundtrackSlider, "Music")
	configurar_slider($CenterContainer/Panel/GridContainer/SFXSlider, "SFX")


func configurar_slider(slider: HSlider, bus_name: String) -> void:
	var bus_index = AudioServer.get_bus_index(bus_name)

	if bus_index == -1:
		return

	var volume_db = AudioServer.get_bus_volume_db(bus_index)
	var volume_linear = db_to_linear(volume_db)

	slider.set_value_no_signal(round(volume_linear * 100.0))


func _on_geral_slider_value_changed(value: float) -> void:
	alterar_volume("Master", value)


func _on_soundtrack_slider_value_changed(value: float) -> void:
	alterar_volume("Music", value)


func _on_sfx_slider_value_changed(value: float) -> void:
	alterar_volume("SFX", value)


func alterar_volume(bus_name: String, value: float) -> void:
	var bus_index = AudioServer.get_bus_index(bus_name)

	if bus_index == -1:
		return

	if value <= 0.0:
		AudioServer.set_bus_volume_db(bus_index, -80.0)
	else:
		AudioServer.set_bus_volume_db(bus_index, linear_to_db(value / 100.0))
