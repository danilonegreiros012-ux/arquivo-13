
extends Control

const FUNDO = Color("#09090d")
const VINHO = Color("#8f1d2c")
const DOURADO = Color("#c5a46d")
const TEXTO = Color("#e8e0d4")

var escolhas = []
var suspeito_acusado = ""
var resultado = ""
var painel
var titulo
var descricao

func _ready():
    criar_interface()

func criar_interface():
    var fundo = ColorRect.new()
    fundo.color = FUNDO
    fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(fundo)

    painel = VBoxContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER)
    painel.position = Vector2(-250, -200)
    painel.custom_minimum_size = Vector2(500, 400)
    painel.add_theme_constant_override("separation", 18)
    add_child(painel)

    titulo = Label.new()
    titulo.text = "CENTRAL DE DECISÕES"
    titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    titulo.add_theme_font_size_override("font_size", 28)
    titulo.add_theme_color_override("font_color", VINHO)
    painel.add_child(titulo)

    descricao = Label.new()
    descricao.text = "Suas decisões podem mudar o rumo da investigação."
    descricao.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    descricao.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    descricao.add_theme_color_override("font_color", TEXTO)
    painel.add_child(descricao)

    adicionar_botao("CONFIAR EM CLARA", escolher.bind("Confiar em Clara"))
    adicionar_botao("PRESSIONAR MAURO", escolher.bind("Pressionar Mauro"))
    adicionar_botao("INVESTIGAR AUGUSTO", escolher.bind("Investigar Augusto"))

    var divisor = HSeparator.new()
    painel.add_child(divisor)

    adicionar_botao("ACUSAR MAURO", acusar.bind("Mauro"))
    adicionar_botao("ACUSAR CLARA", acusar.bind("Clara"))
    adicionar_botao("ACUSAR AUGUSTO", acusar.bind("Augusto"))

func adicionar_botao(texto, acao):
    var botao = Button.new()
    botao.text = texto
    botao.custom_minimum_size = Vector2(360, 48)
    botao.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
    botao.pressed.connect(acao)
    painel.add_child(botao)

func escolher(decisao):
    escolhas.append(decisao)
    descricao.text = "Decisão registrada:\n" + decisao

func acusar(nome):
    suspeito_acusado = nome

    if nome == "Augusto":
        resultado = "CORRETO"
        descricao.text = "ACUSAÇÃO CORRETA!\nAs evidências apontam para Augusto."
    else:
        resultado = "INCORRETO"
        descricao.text = "ACUSAÇÃO INCONSISTENTE.\nAinda existem pistas que precisam ser analisadas."

    titulo.text = "RESULTADO DA INVESTIGAÇÃO"

func obter_escolhas():
    return escolhas.duplicate()

func obter_acusacao():
    return suspeito_acusado
