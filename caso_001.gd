
extends RefCounted
class_name Caso001

const TITULO = "O ÚLTIMO REGISTRO"
const LOCAL = "Arquivo Histórico de Santa Augusta"

const DESAPARECIDO = {
    "nome": "Henrique Valença",
    "idade": 42,
    "profissao": "Responsável pelo arquivo"
}

const MENSAGEM = "Se amanhã eu não estiver aqui, procure o registro que foi alterado."

const SUSPEITOS = [
    {
        "nome": "Mauro",
        "cargo": "Segurança",
        "descricao": "Trabalhava na noite do desaparecimento."
    },
    {
        "nome": "Clara",
        "cargo": "Assistente",
        "descricao": "Recebeu uma mensagem de Henrique."
    },
    {
        "nome": "Augusto",
        "cargo": "Diretor",
        "descricao": "Tinha acesso aos registros administrativos."
    }
]

const PISTAS = [
    {
        "nome": "Inventário alterado",
        "descricao": "Uma alteração manuscrita aparece no inventário."
    },
    {
        "nome": "Acesso digital",
        "descricao": "Um registro aponta acesso usando a sessão da direção."
    },
    {
        "nome": "Câmera interrompida",
        "descricao": "Existe um pedido de manutenção relacionado às câmeras."
    },
    {
        "nome": "Mensagem de Henrique",
        "descricao": "Henrique deixou um aviso para Clara."
    },
    {
        "nome": "Comprovante de transporte",
        "descricao": "Um documento pode ajudar a reconstruir o trajeto."
    }
]

static func obter_resumo() -> String:
    return TITULO + "\nLocal: " + LOCAL + "\nDesaparecido: " + DESAPARECIDO["nome"]

static func obter_suspeitos() -> Array:
    return SUSPEITOS.duplicate(true)

static func obter_pistas() -> Array:
    return PISTAS.duplicate(true)
