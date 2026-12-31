
extends Control

const DADOS_CASO = preload("res://caso_001.gd")
var painel: VBoxContainer

func _ready():
    criar_interface()

func criar_interface():
    var fundo = ColorRect.new()
    fundo.color = Color("#09090d")
    fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(fundo)

    painel = VBoxContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER)
    painel.position = Vector2(-260, -280)
    painel.custom_minimum_size = Vector2(520, 560)
    painel.add_theme_constant_override("separation", 15)
    add_child(painel)

    adicionar_titulo("PAINEL DE INVESTIGAÇÃO")
    adicionar_texto("CASO 001 — O ÚLTIMO REGISTRO")
    adicionar_texto("LOCAL: " + DADOS_CASO.LOCAL)
    
    adicionar_divisor()
    adicionar_titulo("SUSPEITOS")

    for suspeito in DADOS_CASO.SUSPEITOS:
        var texto = suspeito["nome"] + " — " + suspeito["cargo"]
        adicionar_texto(texto)

    adicionar_divisor()
    adicionar_titulo("PISTAS ENCONTRADAS")

    for pista in DADOS_CASO.PISTAS:
        adicionar_texto("• " + pista["nome"])

    adicionar_divisor()

    var aviso = Label.new()
    aviso.text = "ANALISE CADA PISTA ANTES DE APONTAR UM CULPADO."
    aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    aviso.add_theme_color_override("font_color", Color("#c5a46d"))
    aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    painel.add_child(aviso)

    adicionar_divisor()
    adicionar_titulo("CONTINUE A INVESTIGAÇÃO")

    criar_botao_navegacao("INTERROGAR SUSPEITOS", "res://interrogatorio.tscn")
    criar_botao_navegacao("VER EVIDÊNCIAS", "res://evidencias.tscn")
    criar_botao_navegacao("TOMAR DECISÕES", "res://decisoes.tscn")

func adicionar_titulo(texto):
    var label = Label.new()
    label.text = texto
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    label.add_theme_font_size_override("font_size", 22)
    label.add_theme_color_override("font_color", Color("#8f1d2c"))
    painel.add_child(label)

func adicionar_texto(texto):
    var label = Label.new()
    label.text = texto
    label.add_theme_font_size_override("font_size", 15)
    label.add_theme_color_override("font_color", Color("#e8e0d4"))
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    painel.add_child(label)

func adicionar_divisor():
    var divisor = HSeparator.new()
    painel.add_child(divisor)
func criar_botao_navegacao(texto, caminho):
    var botao = Button.new()
    botao.text = texto
    botao.custom_minimum_size = Vector2(350, 50)
    botao.pressed.connect(func():
        if ResourceLoader.exists(caminho):
            get_tree().change_scene_to_file(caminho)
        else:
            push_warning("Cena não encontrada: " + caminho)
    )
    painel.add_child(botao)
