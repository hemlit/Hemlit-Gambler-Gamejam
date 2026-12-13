extends Node


var game_manager: GameManager

# Fire Spawner
func FireQuantity() -> int:
	match game_manager.level:
		0, 1:
			return 0
		_:
			return 1


func FireScheduleInterval() -> float:
	match game_manager.level:
		0, 1, 2, 3:
			return randf_range(15, 27)
		4, 5, 6, 7, 8:
			return randf_range(14, 21)
		_:
			return randf_range(10, 16)

			
func FireSecondsToLive() -> float:
	return 0.56
	

# Mole Face
func MoleKillIncrement() -> float:
	match game_manager.level:
		0, 1, 2, 3, 4, 5:
			return 0.04
		_:
			return 0.05

func MoleSpawnTimer() -> float:
	match game_manager.level:
		0, 1, 2, 3, 4, 5:
			return randf_range(1, 2)
		_:
			return randf_range(0.6, 1.8)
	
func MoleSpawnQuantity() -> int:
	return randi() % 2 + 1
	
func MoleTimeoutTime() -> float:
	match game_manager.level:
		0, 1, 2:
			return randf_range(2, 3)
		3, 4, 5:
			return randf_range(1, 1.7)
		_:
			return randf_range(0.3, 1)

func DangerScreenSize() -> float:
	# should be between 0 < size <= 0.5
	match game_manager.level:
		0:
			return 0.4
		1, 2, 3:
			return randf_range(0.32, 0.38)
		4, 5, 6, 7:
			return randf_range(0.26, 0.3)
		_:
			return randf_range(0.2, 0.24)
			
func MoleFaceHandVelocity() -> float:
	match game_manager.level:
		0, 1, 2, 3:
			return 0.004
		_:
			return 0.0052
			
			
# radio
func RadioTopHandMaxVelocity() -> float:
	return 2

func RadioTopMarkerMaxVelocity() -> float:
	return 1.6

func RadioTopMarkerNewVelocity() -> float:
	match game_manager.level:
		0, 1, 2:
			return randf_range(0.2,  LevelManager.RadioTopMarkerMaxVelocity() - 0.7)
		3, 4, 5:
			return randf_range(0.6, 0.8)
		_:
			return randf_range(0.5, LevelManager.RadioTopMarkerMaxVelocity())
	
func RadioTopMarkerNewSize() -> float:
	match game_manager.level:
		0, 1, 2:
			return randf_range(0.8, 1.2)
		3, 4, 5:
			return randf_range(0.5, 0.7)
		_:
			return randf_range(0.4, 0.5)
	


# Shapes face



		
func TimerManSeconds() -> float:
	match game_manager.level:
		0, 1, 3, 9, 11:
			return 0
		2, 4:
			return 15
		6: 
			return 45
		_:
			return 30
			


func ShapesQuantityOfShapes() -> int:
	match game_manager.level:
		0, 1, 2, 3:
			return randi_range(3,4)
		4, 5, 6, 7, 8:
			return randi_range(3, 5)
		_:
			return randi_range(4, 6)
			
