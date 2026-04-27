extends CanvasLayer

var time_passed = 0.0
var score = 100
var running = true

@onready var timer_label = $TimerLabel
@onready var score_label = $ScoreLabel

func _ready():
	add_to_group("ui")

func _process(delta):
	if not running:
		return
	
	time_passed += delta
	score = max(0, 100 - int(time_passed * 2))
	
	timer_label.text = "Time: %.1f" % time_passed
	score_label.text = "Score: " + str(score)

func stop_timer():
	running = false
