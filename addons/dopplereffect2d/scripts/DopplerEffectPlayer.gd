##A 2d Audio Stream Player which applies the doppler effect when either the Audio Emitter or Listener is moving.
extends AudioStreamPlayer2D
class_name DopplerEffectPlayer

##Turn the effect on or off.
@export var DopplerEnabled = true
##AudioListener2D node.
@export var Listener:AudioListener2D
##Speed of sound in meters per second.
@export var SpeedOfSound:float = 343
##Pixels per Meter in game.
@export var PixelsPerMeter:float = 32

##How often the pitch audio should be updated.
@export var MaxUpdateFrequency = 0.01
##Helps prevent audio artefacts.
@export var Smoothing:int = 3

var _sosPixels:float
var _samples:Array[float]
var _distance:float
var _lastDistance:float
var _approachVelocity:float
var _dopplerShift:float = 1
var _smootheShift:float
var _lastPosition:Vector2 = Vector2.ZERO
var _lastListenerPosition:Vector2 = Vector2.ZERO
var _updateTime:float =0
#https://www.grc.nasa.gov/www/k-12/airplane/doppler.html

func _enter_tree() -> void:
	for i in range(0, Smoothing):
		_samples.append(_dopplerShift)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_sosPixels=SpeedOfSound*PixelsPerMeter
	if Listener==null:
		_FindAudioListenerRecurse(get_tree().root)
	if Listener==null:
		push_error("No Audio Listener In Scene")
		assert(false)
	else:
		_lastPosition = global_position
		_lastListenerPosition = Listener.global_position


func _FindAudioListenerRecurse(node:Node):
	var children = node.get_children()
	if len(children) > 0:
		for child in children:
			if child is AudioListener2D:
				Listener = child as AudioListener2D
				print_debug("Node Found! " +str(Listener))
				return
			else:
				_FindAudioListenerRecurse(child)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if DopplerEnabled:
		var ListenerPosition:Vector2 = Listener.global_position
		var gposition = global_position
		#Distance from the emitter to the listener
		_distance=(Listener.global_position-gposition).length()
		#Calculate approach velocity by subtracting the current distance from the last distance measured and devide by delta
		_approachVelocity = (_distance - _lastDistance)/delta
		#calculate the doppler shift percentage snapped to 1% 
		var DopplerShift = snappedf(_sosPixels/(_sosPixels+_approachVelocity), 0.01)
		
		#Smoothing
		if len(_samples)==Smoothing:
			_samples.pop_front()
		_samples.push_back(DopplerShift)
		var out:float = 0
		for sample in _samples:
			out+=sample
		_smootheShift = out/Smoothing
		
		#Apply doppler shift to the audio.
		if _updateTime>=MaxUpdateFrequency:
			_updateTime=0
			pitch_scale=_smootheShift
			
		#update data for next frame calculation
		_lastDistance = _distance
		_lastListenerPosition = Listener.global_position
		_lastPosition = global_position 
		_updateTime+=delta
