
extends Control

const COR_FUNDO = Color("#09090d")
const COR_VINHO = Color("#8f1d2c")
const COR_DOURADO = Color("#c5a46d")
const COR_TEXTO = Color("#e8e0d4")

var evidencias = [
    {
        "nome": "Inventário alterado",
        "local": "Arquivo administrativo",
        "descricao": "Uma alteração manuscrita aparece no inventário. A caligrafia e a data precisam ser investigadas.",
        "descoberta": true
    },
    {
        "nome": "Registro de acesso",
        "local": "Terminal da direção",
        "descricao": "O sistema registra um acesso utilizando uma sessão da direção.",
        "descoberta": false
    },
    {
        "nome": "Interrupção das câmeras",
        "local": "Sala de segurança",
        "descricao": "Um pedido de manutenção foi registrado durante o período investigado.",
        "descoberta": false
    },
    {
        "nome": "Mensagem de Henrique",
        "local": "Celular de Clara",
        "descricao": "Henrique escreveu: Se amanhã eu não estiver aqui, procure o registro que foi alterado.",
        "descoberta": true
    },
    {
        "nome": "Comprovante de transporte",
        "local": "Mesa de Henrique",
        "descricao": "Um comprovante pode ajudar a reconstruir os deslocamentos de Henrique.",
        "descoberta": false
    }
]

var painel
var titulo
var descricao
var lista

func _ready():
    criar_interface()
    atualizar_lista()

func criar_interface():
    var fundo = ColorRect.new()
    fundo.color = COR_FUNDO
    fundo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(fundo)

    painel = VBoxContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER)
    painel.position = Vector2(-260, -280)
    painel.custom_minimum_size = Vector2(520, 560)
    painel.add_theme_constant_override("separation", 15)
    add_child(painel)

    titulo = Label.new()
    titulo.text = "CENTRAL DE EVIDÊNCIAS"
    titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    titulo.add_theme_font_size_override("font_size", 28)
    titulo.add_theme_color_override("font_color", COR_VINHO)
    painel.add_child(titulo)

    var subtitulo = Label.new()
    subtitulo.text = "CASO 001 — O ÚLTIMO REGISTRO"
    subtitulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    subtitulo.add_theme_color_override("font_color", COR_DOURADO)
    painel.add_child(subtitulo)

    lista = VBoxContainer.new()
    lista.add_theme_constant_override("separation", 8)
    painel.add_child(lista)

    descricao = Label.new()
    descricao.text = "Selecione uma evidência para examinar."
    descricao.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    descricao.add_theme_color_override("font_color", COR_TEXTO)
    painel.add_child(descricao)

func atualizar_lista():
    for filho in lista.get_children():
        filho.queue_free()

    for i in range(evidencias.size()):
        var evidencia = evidencias[i]
        var botao = Button.new()

        if evidencia["descoberta"]:
            botao.text = "✓ " + evidencia["nome"]
        else:
            botao.text = "🔒 Evidência ainda não encontrada"

        botao.custom_minimum_size = Vector2(460, 45)
        botao.pressed.connect(examinar_evidencia.bind(i))
        lista.add_child(botao)

func examinar_evidencia(indice):
    var evidencia = evidencias[indice]

    if not evidencia["descoberta"]:
        descricao.text = "Esta evidência ainda não foi descoberta."
        return

    descricao.text = evidencia["nome"] + "\nLocal: " + evidencia["local"] + "\n\n" + evidencia["descricao"]

func descobrir_evidencia(indice):
    if indice >= 0 and indice < evidencias.size():
        evidencias[indice]["descoberta"] = true
        atualizar_lista()

func obter_evidencias_descobertas():
    var resultado = []

    for evidencia in evidencias:
        if evidencia["descoberta"]:
            resultado.append(evidencia.duplicate(true))

    return resultado
