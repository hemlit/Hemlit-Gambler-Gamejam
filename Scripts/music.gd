extends Node

@onready var player: AudioStreamPlayer = $AudioStreamPlayer
@onready var synced: AudioStreamSynchronized = player.stream as AudioStreamSynchronized

func play(from_pos := 0.0) -> void:
	if synced and synced.stream_count > 0 and not player.playing:
		player.play(from_pos)

func stop() -> void:
	player.stop()

func set_track_enabled(index: int, enabled: bool) -> void:
	if synced and index >= 0 and index < synced.stream_count:
		synced.set_sync_stream_volume(index, 0.0 if enabled else -80.0)

func set_track_volume(index: int, db: float) -> void:
	if synced and index >= 0 and index < synced.stream_count:
		synced.set_sync_stream_volume(index, db)
		
