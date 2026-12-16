extends Node3D
class_name VerdantTrialManager

signal trial_completed(elapsed_seconds: float)

const TRIAL_ID := "verdant_resonance_run"
const TRIAL_DURATION := 180.0
const GATE_RADIUS := 2.2
const GATES := [
    {"id": "riverglass", "name": "RIVERGLASS CROSSING", "position": Vector3(0.0, 1.25, -2.0), "color": Color(0.22, 0.88, 0.92)},
    {"id": "observatory", "name": "CANOPY OBSERVATORY", "position": Vector3(-28.0, 1.25, -28.0), "color": Color(0.95, 0.78, 0.34)},
    {"id": "shrine", "name": "FORGOTTEN SHRINE", "position": Vector3(28.0, 1.25, -24.0), "color": Color(0.75, 0.58, 0.98)},
    {"id": "basin", "name": "MISTFALL BASIN", "position": Vector3(28.0, 1.25, 28.0), "color": Color(0.28, 0.78, 0.88)},
    {"id": "great_root", "name": "THE GREAT ROOT", "position": Vector3(0.0, 1.25, -48.0), "color": Color(0.54, 0.88, 0.48)}
]

var collected: Dictionary = {}
var elapsed := 0.0
var finished := false
var status_label: Label
var time_label: Label
var gate_nodes: Array[MeshInstance3D] = []

func _ready() -> void:
    _create_gates()
    _create_trial_hud()
    _refresh_hud()

func _process(delta: float) -> void:
    if finished:
        return
    elapsed += delta
    for index in range(gate_nodes.size()):
        var pulse := 1.0 + sin(elapsed * 2.4 + float(index)) * 0.045
        gate_nodes[index].scale = Vector3.ONE * pulse
    _refresh_hud()
    if elapsed >= TRIAL_DURATION:
        finished = true
        status_label.text = "TIME UP  •  %d / %d WAYMARKS" % [collected.size(), GATES.size()]

func _create_gates() -> void:
    for gate_data in GATES:
        var gate_id := str(gate_data["id"])
        var gate := Area3D.new()
        gate.name = "TrialGate_" + gate_id
        gate.position = gate_data["position"]
        gate.collision_layer = 0
        gate.collision_mask = 1
        gate.body_entered.connect(_on_gate_body_entered.bind(gate_id))
        var collision := CollisionShape3D.new()
        var sphere := SphereShape3D.new()
        sphere.radius = GATE_RADIUS
        collision.shape = sphere
        gate.add_child(collision)
        add_child(gate)

        var ring := MeshInstance3D.new()
        ring.name = "ResonanceRing_" + gate_id
        var torus := TorusMesh.new()
        torus.inner_radius = 1.35
        torus.outer_radius = 1.62
        torus.rings = 36
        torus.ring_segments = 12
        ring.mesh = torus
        var material := StandardMaterial3D.new()
        material.albedo_color = gate_data["color"]
        material.emission_enabled = true
        material.emission = gate_data["color"]
        material.emission_energy_multiplier = 1.8
        material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
        ring.material_override = material
        ring.position = gate_data["position"]
        ring.rotation.x = deg_to_rad(90.0)
        add_child(ring)
        gate_nodes.append(ring)

        var beacon := MeshInstance3D.new()
        var orb := SphereMesh.new()
        orb.radius = 0.22
        orb.height = 0.44
        beacon.mesh = orb
        beacon.material_override = material
        beacon.position = gate_data["position"] + Vector3.UP * 1.15
        add_child(beacon)

func _create_trial_hud() -> void:
    var layer := CanvasLayer.new()
    layer.name = "TrialHUD"
    add_child(layer)
    var panel := PanelContainer.new()
    panel.position = Vector2(22.0, 142.0)
    panel.custom_minimum_size = Vector2(330.0, 92.0)
    layer.add_child(panel)
    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 5)
    panel.add_child(layout)
    var heading := Label.new()
    heading.text = "VERDANT TRIAL  •  RESONANCE RUN"
    heading.add_theme_font_size_override("font_size", 15)
    layout.add_child(heading)
    time_label = Label.new()
    time_label.add_theme_font_size_override("font_size", 23)
    layout.add_child(time_label)
    status_label = Label.new()
    status_label.add_theme_font_size_override("font_size", 14)
    layout.add_child(status_label)

func _on_gate_body_entered(body: Node3D, gate_id: String) -> void:
    if finished or collected.has(gate_id) or not body.is_in_group("player"):
        return
    collected[gate_id] = true
    for index in range(GATES.size()):
        if str(GATES[index]["id"]) == gate_id:
            gate_nodes[index].visible = false
            break
    if collected.size() >= GATES.size():
        finished = true
        trial_completed.emit(elapsed)
        ProgressStore.complete_trial(TRIAL_ID, elapsed)
        ProgressStore.unlock_reward("cosmetic_resonance_trail")
        var best := ProgressStore.get_trial_best_time(TRIAL_ID)
        status_label.text = "TRIAL COMPLETE  •  BEST %02d:%02d" % [int(best) / 60, int(best) % 60]

func _refresh_hud() -> void:
    if time_label == null or status_label == null:
        return
    var remaining := maxi(0, int(ceil(TRIAL_DURATION - elapsed)))
    time_label.text = "TIME  %02d:%02d" % [remaining / 60, remaining % 60]
    if not finished:
        var best := ProgressStore.get_trial_best_time(TRIAL_ID)
        var best_text := "NO RECORD" if best <= 0.0 else "BEST %02d:%02d" % [int(best) / 60, int(best) % 60]
        status_label.text = "RESONANCE WAYMARKS  %d / %d  •  %s" % [collected.size(), GATES.size(), best_text]
