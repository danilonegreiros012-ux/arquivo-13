
extends Control

var suspeito_atual = "Mauro"
var pergunta_atual = 0
var interrogatorios = {
    "Mauro": {
        "cargo": "Segurança",
        "perguntas": [
            {
                "pergunta": "Onde você estava na noite do desaparecimento?",
                "resposta": "Eu estava fazendo a ronda no corredor principal."
            },
            {
                "pergunta": "Você percebeu algo estranho nas câmeras?",
                "resposta": "Uma delas ficou fora do ar. Disseram que era manutenção."
            },
            {
                "pergunta": "Você conhecia Henrique?",
                "resposta": "Conhecia. Ele parecia preocupado naquela noite."
            }
        ]
    },
    "Clara": {
        "cargo": "Assistente",
        "perguntas": [
            {
                "pergunta": "Quando falou com Henrique pela última vez?",
                "resposta": "Recebi uma mensagem dele antes de desaparecer."
            },
            {
                "pergunta": "Ele parecia estar com medo?",
                "resposta": "Sim. Disse que havia descoberto algo importante."
            },
            {
                "pergunta": "Você sabe o que foi alterado no inventário?",
                "resposta": "Henrique mencionou um registro que não deveria ter sido modificado."
            }
        ]
    },
    "Augusto": {
        "cargo": "Diretor",
        "perguntas": [
            {
                "pergunta": "O senhor acessou o sistema naquela noite?",
                "resposta": "Não me lembro de ter acessado o sistema."
            },
            {
                "pergunta": "Por que houve uma interrupção nas câmeras?",
                "resposta": "Foi uma manutenção de rotina."
            },
            {
                "pergunta": "O senhor conhecia Henrique?",
                "resposta": "É claro. Ele trabalhava sob minha supervisão."
            }
        ]
    }
}

var painel
var titulo
var pergunta_label
var resposta_label
var botao_proxima

func _ready():
    criar_interface()
    mostrar_pergunta()

func criar_interface():
    var fundo = ColorRect.new()
    fundo.color = Color("#09090d")
    fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(fundo)

    painel = VBoxContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER)
    painel.position = Vector2(-260, -180)
    painel.custom_minimum_size = Vector2(520, 360)
    painel.add_theme_constant_override("separation", 24)
    add_child(painel)

    titulo = Label.new()
    titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    titulo.add_theme_font_size_override("font_size", 30)
    titulo.add_theme_color_override("font_color", Color("#8f1d2c"))
    painel.add_child(titulo)

    pergunta_label = Label.new()
    pergunta_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    pergunta_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    pergunta_label.add_theme_font_size_override("font_size", 20)
    pergunta_label.add_theme_color_override("font_color", Color("#c5a46d"))
    painel.add_child(pergunta_label)

    resposta_label = Label.new()
    resposta_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    resposta_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    resposta_label.add_theme_font_size_override("font_size", 17)
    resposta_label.add_theme_color_override("font_color", Color("#e8e0d4"))
    painel.add_child(resposta_label)

    botao_proxima = Button.new()
    botao_proxima.text = "PRÓXIMA PERGUNTA"
    botao_proxima.custom_minimum_size = Vector2(300, 55)
    botao_proxima.pressed.connect(proxima_pergunta)
    painel.add_child(botao_proxima)

    var botao_mauro = Button.new()
    botao_mauro.text = "INTERROGAR MAURO"
    botao_mauro.pressed.connect(func(): selecionar_suspeito("Mauro"))
    painel.add_child(botao_mauro)

    var botao_clara = Button.new()
    botao_clara.text = "INTERROGAR CLARA"
    botao_clara.pressed.connect(func(): selecionar_suspeito("Clara"))
    painel.add_child(botao_clara)

    var botao_augusto = Button.new()
    botao_augusto.text = "INTERROGAR AUGUSTO"
    botao_augusto.pressed.connect(func(): selecionar_suspeito("Augusto"))
    painel.add_child(botao_augusto)

func mostrar_pergunta():
    var dados = interrogatorios[suspeito_atual]
    var perguntas = dados["perguntas"]

    titulo.text = suspeito_atual.to_upper() + " — " + dados["cargo"]

    if pergunta_atual < perguntas.size():
        pergunta_label.text = perguntas[pergunta_atual]["pergunta"]
        resposta_label.text = perguntas[pergunta_atual]["resposta"]
        botao_proxima.text = "PRÓXIMA PERGUNTA"
    else:
        pergunta_label.text = "INTERROGATÓRIO CONCLUÍDO"
        resposta_label.text = "Você já fez todas as perguntas disponíveis."
        botao_proxima.text = "RECOMEÇAR"

func proxima_pergunta():
    var total = interrogatorios[suspeito_atual]["perguntas"].size()

    if pergunta_atual < total - 1:
        pergunta_atual += 1
    else:
        pergunta_atual = 0

    mostrar_pergunta()

func selecionar_suspeito(nome):
    suspeito_atual = nome
    pergunta_atual = 0
    mostrar_pergunta()
