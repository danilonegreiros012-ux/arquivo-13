
extends Node

var musica = AudioStreamPlayer.new()
var efeitos = AudioStreamPlayer.new()

var volume_musica = 0.7
var volume_efeitos = 0.8

var musica_atual = ""

func _ready():
    add_child(musica)
    add_child(efeitos)

    musica.volume_db = linear_to_db(volume_musica)
    efeitos.volume_db = linear_to_db(volume_efeitos)

func tocar_musica(caminho):
    if not ResourceLoader.exists(caminho):
        push_warning("Música não encontrada: " + caminho)
        return

    var recurso = load(caminho)

    if recurso is AudioStream:
        musica.stream = recurso
        musica.play()
        musica_atual = caminho

func parar_musica():
    musica.stop()
    musica_atual = ""

func tocar_efeito(caminho):
    if not ResourceLoader.exists(caminho):
        push_warning("Efeito não encontrado: " + caminho)
        return

    var recurso = load(caminho)

    if recurso is AudioStream:
        efeitos.stream = recurso
        efeitos.play()

func definir_volume_musica(valor):
    volume_musica = clamp(valor, 0.0, 1.0)
    musica.volume_db = linear_to_db(max(volume_musica, 0.001))

func definir_volume_efeitos(valor):
    volume_efeitos = clamp(valor, 0.0, 1.0)
    efeitos.volume_db = linear_to_db(max(volume_efeitos, 0.001))

func obter_volume_musica():
    return volume_musica

func obter_volume_efeitos():
    return volume_efeitos

func esta_tocando():
    return musica.playing
