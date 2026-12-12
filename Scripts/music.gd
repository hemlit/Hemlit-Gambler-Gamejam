extends Node
class_name MusicManager

@onready var player: AudioStreamPlayer = $AudioStreamPlayer
@onready var synced: AudioStreamSynchronized = player.stream as AudioStreamSynchronized
@onready var tension_cymbal: AudioStreamPlayer = $Cymbal
var last_db_value: float

func play(from_pos := 0.0) -> void:
	if last_db_value != null:
		player.volume_db = last_db_value
	if synced and synced.stream_count > 0 and not player.playing:
		player.play(from_pos)

func stop() -> void:
	player.stop()
	
func stop_with_ease() -> void:
	last_db_value = player.volume_db
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(player, "volume_db", -40.0, 1)
	tween.tween_callback(stop)
	tension_cymbal.play()

func set_track_enabled(index: int, enabled: bool) -> void:
	if synced and index >= 0 and index < synced.stream_count:
		synced.set_sync_stream_volume(index, 0.0 if enabled else -80.0)

func set_track_volume(index: int, db: float) -> void:
	if synced and index >= 0 and index < synced.stream_count:
		synced.set_sync_stream_volume(index, db)
		
