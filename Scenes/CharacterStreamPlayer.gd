extends AudioStreamPlayer3D
class_name CharacterStreamPlayer


var allPlaylist: Array[Array]
@onready var currentPlaylist: Array[Resource]

var looping: bool = true
var loopOverflow: int = 0
var idleTime: float = 0

var endTimes: bool = false


func playRandom() -> void:
	if playing == true:
		await finished
	stream = currentPlaylist.pick_random()
	playing = true


func playRandomFromPlaylist(playlist: Array[Resource]) -> void:
	looping = false
	if playing == true:
		await finished
	stream = playlist.pick_random()
	playing = true
	looping = true


func loopPlay(numberOfLoops: int) -> void:
	loopOverflow += 1
	if looping and loopOverflow <= numberOfLoops:
		playRandom()
		await finished
		#print(loopOverflow)
		loopPlay(numberOfLoops)
	else:
		loopOverflow = 0
		looping = false	


func addToPlaylist(playlist: Array[Resource]) -> void:
	currentPlaylist.append_array(playlist)

func changeCurrentPlaylist(playlist: Array[Resource]) -> void:
	currentPlaylist = playlist

func getPlaylist(playlistEnum: int) -> Array[Resource]:
	return allPlaylist[playlistEnum]
