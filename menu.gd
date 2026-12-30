

extends Control

const VINHO = Color("#8f1d2c")
const DOURADO = Color("#c5a46d")
const TEXTO = Color("#e8e0d4")
const FUNDO = Color("#09090d")

func _ready():
    criar_menu()

func criar_menu():
    var fundo = ColorRect.new()
    fundo.color = FUNDO
    fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(fundo)

    var linha = ColorRect.new()
    linha.color = VINHO
    linha.size = Vector2(5, 180)
    linha.position = Vector2(35, 120)
    add_child(linha)

    var layout = VBoxContainer.new()
    layout.set_anchors_preset(Control.PRESET_CENTER)
    layout.position = Vector2(-250, -190)
    layout.custom_minimum_size = Vector2(500, 380)
    layout.add_theme_constant_override("separation", 20)
    add_child(layout)

    var marca = Label.new()
    marca.text = "ORGANIZAÇÃO SECRETA"
    marca.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    marca.add_theme_font_size_override("font_size", 14)
    marca.add_theme_color_override("font_color", DOURADO)
    layout.add_child(marca)

    var titulo = Label.new()
    titulo.text = "ARQUIVO 13"
    titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    titulo.add_theme_font_size_override("font_size", 52)
    titulo.add_theme_color_override("font_color", VINHO)
    layout.add_child(titulo)

    var subtitulo = Label.new()
    subtitulo.text = "TODA PISTA CONTA. TODA MENTIRA DEIXA RASTROS."
    subtitulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    subtitulo.add_theme_font_size_override("font_size", 12)
    subtitulo.add_theme_color_override("font_color", TEXTO)
    layout.add_child(subtitulo)

    var separador = HSeparator.new()
    layout.add_child(separador)

    criar_botao(layout, "INICIAR INVESTIGAÇÃO", iniciar)
    criar_botao(layout, "CONTINUAR", continuar)
    criar_botao(layout, "CONFIGURAÇÕES", configuracoes)

    var rodape = Label.new()
    rodape.text = "CLASSIFICAÇÃO: CONFIDENCIAL"
    rodape.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    rodape.add_theme_font_size_override("font_size", 11)
    rodape.add_theme_color_override("font_color", DOURADO)
    layout.add_child(rodape)

func criar_botao(pai, texto, acao):
    var botao = Button.new()
    botao.text = texto
    botao.custom_minimum_size = Vector2(360, 52)
    botao.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
    botao.add_theme_font_size_override("font_size", 16)
    botao.add_theme_color_override("font_color", TEXTO)
    botao.add_theme_color_override("font_hover_color", DOURADO)
    botao.pressed.connect(acao)
    pai.add_child(botao)

func iniciar():
    print("Iniciando Caso 001")

func continuar():
    print("Verificando investigação salva")

func configuracoes():
    print("Abrindo configurações")
