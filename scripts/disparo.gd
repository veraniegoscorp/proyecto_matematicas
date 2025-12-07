extends Area2D

var t := -5.0
var speed := 2.5
var expr := Expression.new()
var valid := false

func start_movement(funcion_string:String):
	 # Reemplazar ^ por pow()
	$"camara_disparo".make_current()
	self.visible=true
	funcion_string = _convert_powers(funcion_string)
	expr = Expression.new()
	var error = expr.parse(funcion_string, ["x"])
	if error != OK:
		print("Error en expresión:", error)
		valid = false
		return
	valid = true
	t = 0.0


func _process(delta):
	if not valid:
		return

	t += delta * speed

	# Evaluamos y sacamos el valor y = f(x)
	var y = expr.execute([t], self)
	if typeof(y) == TYPE_NIL:
		print("Error ejecutando función")
		valid = false
		return

	# Movemos el Area2D según la curva
	global_position = Vector2(t * 50, -y * 50)

func _convert_powers(formula:String) -> String:
	var regex = RegEx.new()
	regex.compile(r"(\([^()]+\)|[a-zA-Z0-9\.]+)\^([0-9]+)")

	while true:
		var result = regex.search(formula)
		if result == null:
			break

		var base = result.get_string(1)
		var exponente = result.get_string(2)  # << cambiado aquí
		var pow_str = "pow(%s,%s)" % [base, exponente]

		formula = formula.substr(0, result.get_start()) + pow_str + formula.substr(result.get_end())
	return formula


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
		queue_free()
		var camara1 = get_node("/root/main/camapra principal")
		camara1.make_current()
