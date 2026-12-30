extends Control

func _ready():
    var layout = VBoxContainer.new()
    layout.set_anchors_preset(Control.PRESET_CENTER)
    layout.position = Vector2(-220, -160)
    layout.custom_minimum_size = Vector2(440, 320)
    layout.add_theme_constant_override("separation", 22)
    add_child(layout)

    var titulo = Label.new()
    titulo.text = "ARQUIVO 13"
    titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    titulo.add_theme_font_size_override("font_size", 48)
    titulo.add_theme_color_override("font_color", Color("#b52b3b"))
    layout.add_child(titulo)

    var subtitulo = Label.new()
    subtitulo.text = "TODA PISTA CONTA. TODA MENTIRA DEIXA RASTROS."
    subtitulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    subtitulo.add_theme_font_size_override("font_size", 12)
    subtitulo.add_theme_color_override("font_color", Color("#c5b9aa"))
    layout.add_child(subtitulo)

    var iniciar = Button.new()
    iniciar.text = "INICIAR INVESTIGAÇÃO"
    iniciar.custom_minimum_size = Vector2(300, 55)
    layout.add_child(iniciar)

    var configuracoes = Button.new()
    configuracoes.text = "CONFIGURAÇÕES"
    configuracoes.custom_minimum_size = Vector2(300, 50)
    layout.add_child(configuracoes)

    var sair = Button.new()
    sair.text = "SAIR"
    sair.custom_minimum_size = Vector2(300, 50)
    layout.add_child(sair)
