
extends Node

const CAMINHO = "user://progresso_arquivo13.json"

var progresso = {
    "caso_atual": 1,
    "casos_concluidos": [],
    "pistas_descobertas": [],
    "suspeitos_interrogados": [],
    "decisoes": [],
    "acusacao": ""
}

func _ready():
    carregar_progresso()

func salvar_progresso():
    var arquivo = FileAccess.open(CAMINHO, FileAccess.WRITE)

    if arquivo == null:
        push_error("Não foi possível salvar o progresso.")
        return false

    arquivo.store_string(JSON.stringify(progresso))
    arquivo.close()
    return true

func carregar_progresso():
    if not FileAccess.file_exists(CAMINHO):
        return false

    var arquivo = FileAccess.open(CAMINHO, FileAccess.READ)

    if arquivo == null:
        return false

    var conteudo = arquivo.get_as_text()
    arquivo.close()

    var dados = JSON.parse_string(conteudo)

    if typeof(dados) != TYPE_DICTIONARY:
        return false

    for chave in progresso.keys():
        if dados.has(chave):
            progresso[chave] = dados[chave]

    return true

func registrar_pista(nome):
    if not progresso["pistas_descobertas"].has(nome):
        progresso["pistas_descobertas"].append(nome)
        salvar_progresso()

func registrar_interrogatorio(nome):
    if not progresso["suspeitos_interrogados"].has(nome):
        progresso["suspeitos_interrogados"].append(nome)
        salvar_progresso()

func registrar_decisao(decisao):
    progresso["decisoes"].append(decisao)
    salvar_progresso()

func registrar_acusacao(nome):
    progresso["acusacao"] = nome
    salvar_progresso()

func concluir_caso(numero):
    if not progresso["casos_concluidos"].has(numero):
        progresso["casos_concluidos"].append(numero)
        salvar_progresso()

func obter_progresso():
    return progresso.duplicate(true)

func apagar_progresso():
    progresso = {
        "caso_atual": 1,
        "casos_concluidos": [],
        "pistas_descobertas": [],
        "suspeitos_interrogados": [],
        "decisoes": [],
        "acusacao": ""
    }

    if FileAccess.file_exists(CAMINHO):
        DirAccess.remove_absolute(
            ProjectSettings.globalize_path(CAMINHO)
        )
