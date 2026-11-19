
extends Node2D

const STUDENT_SCENE := preload("res://scenes/characters/student.tscn")
const SCENARIO_SCRIPT = preload("res://scripts/scheduling/scenario_manager.gd")
# Cada unidade lógica terá 2 segundos reais para facilitar as animações.
@export var seconds_per_unit: float = 2.0

# Cenarios para escolher
@export_range(0, 2, 1) var scenario_index: int = 0

var simulation_time: int = 0
var students: Dictionary = {}
var queue_order: Array[Process] = []
var completed_processes: Array[Process] = []
var ready_queue: Array[Process] = []
var waiting_for_selection: bool = false
var current_process: Process = null

@onready var fountain_point: Marker2D = $Classroom/WaterFountain/InteractionPoint
@onready var hud = $HUDLayer/SchedulingHUD
@onready var gantt_chart = $HUDLayer/GanttChart
@onready var results_screen = $HUDLayer/ResultsScreen
@onready var instruction_screen = $HUDLayer/InstructionScreen
@onready var queue_entrance_a: Marker2D = $QueueEntranceA
@onready var queue_entrance_b: Marker2D = $QueueEntranceB


func _ready() -> void:
	scenario_index = GameManager.selected_scenario
	
	# Carrega os processos do cenário selecionado.
	var processes: Array[Process] = SCENARIO_SCRIPT.get_processes(
		"FCFS",
		scenario_index
	)

	var scheduler := FCFSScheduler.new()

	queue_order = scheduler.schedule(processes)
	scheduler.calculate_metrics(queue_order)

	var final_time: int = 0

	for process in queue_order:
		final_time = maxi(final_time, process.completion_time)

	gantt_chart.setup(final_time)

	results_screen.continue_pressed.connect(
		_on_results_continue_pressed
	)

	_create_students(processes)
	_print_process_metrics()

	for student in students.values():
		student.visible = false

	# O HUD agora utiliza a duração real do cenário.
	hud.update_time(0, final_time)
	hud.update_cpu(null)
	hud.update_queue(ready_queue)

	
	instruction_screen.setup(
		"FCFS (First Come, First Served)",
		"COMO FUNCIONA:\n\n"
		+ "O FCFS (primeiro a chegar, primeiro a servir-se) é um algoritmo de escalonamento não preemptivo. "
		+ "Isso significa que, depois que um processo começa a utilizar "
		+ "a CPU, ele continua executando até terminar.\n\n"
		+ "Os processos são atendidos na ordem em que chegam à fila "
		+ "de prontos, como em uma fila comum.",
		"SUA MISSÃO:\n\n"
		+ "Você representa o sistema operacional! Observe a ordem "
		+ "de chegada dos alunos e selecione sempre aquele que está "
		+ "há mais tempo esperando. Cada aluno representa um processo, "
		+ "e o bebedouro representa a CPU.",
		"EXEMPLO:\n\n"
		+ "Se P1 chega no tempo 0, P2 no tempo 1 e P3 no tempo 2, "
		+ "a ordem de execução será P1 → P2 → P3, mesmo que P3 "
		+ "precise de menos tempo para terminar."
	)

	instruction_screen.start_pressed.connect(
		_on_instruction_start_pressed
	)
	instruction_screen.show()

func _run_simulation() -> void:
	var final_time: int = 0

	for process in queue_order:
		final_time = maxi(final_time, process.completion_time)

	while simulation_time <= final_time:
		print("Tempo atual: ", simulation_time)

		_check_arrivals()
		_check_execution_events()

		hud.update_time(simulation_time, final_time)
		hud.update_cpu(current_process)
		hud.update_queue(ready_queue)

		if simulation_time == final_time:
			break

				# Pausa o relógio enquanto o jogador escolhe.
		while waiting_for_selection:
			await get_tree().process_frame

		# Aguarda o aluno chegar ao bebedouro.
		if current_process != null:
			var student: Student = students[current_process.pid]

			while student.is_moving:
				await get_tree().process_frame

		await get_tree().create_timer(seconds_per_unit).timeout
		simulation_time += 1

	print("Simulação finalizada no tempo ", simulation_time)
	results_screen.show_results(queue_order, "FCFS")

func _check_arrivals() -> void:
	for process in queue_order:
		if process.arrival_time == simulation_time:
			var student: Student = students[process.pid]

			student.visible = true
			process.state = "ready"

			ready_queue.append(process)

			print("P", process.pid, " → PRONTO")

			_update_queue_positions()


func _check_execution_events() -> void:
	for process in queue_order:
		if process.completion_time == simulation_time:
			_finish_process(process)

	for process in queue_order:
		if process.start_time == simulation_time:
			waiting_for_selection = true
			hud.clear_feedback()
			print("Aguardando jogador selecionar o próximo processo...")
		
func _start_process(process: Process) -> void:
	# Remove o processo da fila de prontos.
	ready_queue.erase(process)

	# Reorganiza os alunos que continuam aguardando.
	_update_queue_positions()

	current_process = process
	process.state = "running"

	print("P", process.pid, " → EXECUTANDO")

	var student: Student = students[process.pid]

	# A caminhada representa visualmente a troca de contexto.
	student.move_to(fountain_point.global_position)

func _finish_process(process: Process) -> void:
	process.state = "finished"
	completed_processes.append(process)
	
	gantt_chart.add_completed_process(process)

	print("P", process.pid, " → FINALIZADO")

	var student: Student = students[process.pid]

	student.is_moving = false
	student.velocity = Vector2.ZERO
	student.visible = false

	if current_process == process:
		current_process = null


func _create_students(processes: Array[Process]) -> void:
	var spawn_points: Array[Marker2D] = [
		$StudentSpawn1,
		$StudentSpawn2,
		$StudentSpawn3,
		$StudentSpawn4,
		$StudentSpawn5
	]

	for i in range(processes.size()):
		var student := STUDENT_SCENE.instantiate() as Student

		$Students.add_child(student)

		student.global_position = spawn_points[i].global_position
		student.setup(processes[i])
		student.student_selected.connect(_on_student_selected)

		students[processes[i].pid] = student



func _update_queue_positions() -> void:
	var queue_positions: Array[Marker2D] = [
		$QueuePositions/QueuePosition1,
		$QueuePositions/QueuePosition2,
		$QueuePositions/QueuePosition3,
		$QueuePositions/QueuePosition4,
		$QueuePositions/QueuePosition5
	]

	for i in range(ready_queue.size()):
		var process: Process = ready_queue[i]
		var student: Student = students[process.pid]
		var destination: Vector2 = queue_positions[i].global_position

		if not student.has_entered_queue:
			# Primeira entrada: segue o caminho em L.
			student.move_along_path([
				queue_entrance_a.global_position,
				queue_entrance_b.global_position,
				destination
			])

			student.has_entered_queue = true

		elif student.is_entering_queue:
			student.update_queue_destination(destination)
		
		else:
			# Aluno já entrou: move diretamente dentro da fila.
			student.move_to(destination)

func _print_process_metrics() -> void:
	print("\n===== RESULTADOS FCFS =====")

	for process in queue_order:
		print(
			"P", process.pid,
			" | Chegada: ", process.arrival_time,
			" | Início: ", process.start_time,
			" | Término: ", process.completion_time,
			" | Espera: ", process.waiting_time,
			" | Retorno: ", process.turnaround_time
		)

func _get_ready_processes() -> Array[Process]:
	var ready_processes: Array[Process] = []

	for process in queue_order:
		if process.state == "ready":
			ready_processes.append(process)

	return ready_processes

func _on_student_selected(process: Process) -> void:
	if not waiting_for_selection:
		return

	if ready_queue.is_empty():
		return

	var expected_process: Process = ready_queue[0]

	if process == expected_process:
		hud.show_feedback(
			"Correto! P%d é o próximo processo FCFS." % process.pid,
			true
		)

		waiting_for_selection = false
		_start_process(process)
		
	else:
		hud.show_feedback(
			"Incorreto! P%d chegou antes. Tente novamente." % expected_process.pid,
			false
		)

func _on_results_continue_pressed() -> void:
	get_tree().change_scene_to_file(
		"res://scenes/menus/algorithm_selection.tscn"
	)

func _on_instruction_start_pressed() -> void:
	_run_simulation()
