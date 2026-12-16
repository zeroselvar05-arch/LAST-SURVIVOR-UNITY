extends Area3D
class_name BattleRoyaleLootPickup

enum LootType { HEALTH, SHIELD, AMMO, WEAPON }

@export var loot_type: LootType = LootType.HEALTH
@export_range(1.0, 100.0, 1.0) var amount: float = 25.0
@export var display_name: String = "SUPPLY"

var _collected := false

func _ready() -> void:
    add_to_group("battle_loot")
    collision_layer = 0
    collision_mask = 1
    monitoring = true
    body_entered.connect(_on_body_entered)
    _build_visual()

func apply_to(actor: Node) -> bool:
    if _collected or actor == null or (not actor.is_in_group("player") and not actor.is_in_group("battle_bots")):
        return false
    var combatant := actor.get_node_or_null("Combatant")
    var restored := 0.0
    match loot_type:
        LootType.HEALTH:
            if combatant != null and combatant.has_method("restore_health"):
                restored = combatant.restore_health(amount)
        LootType.SHIELD:
            if combatant != null and combatant.has_method("restore_shield"):
                restored = combatant.restore_shield(amount)
        LootType.AMMO:
            var inventory := actor.get_node_or_null("Inventory")
            if inventory != null and inventory.has_method("add_ammo"):
                restored = float(inventory.add_ammo(int(amount)))
            else:
                var weapon := actor.get_node_or_null("Weapon")
                if weapon != null and weapon.has_method("add_reserve_ammo"):
                    restored = float(weapon.add_reserve_ammo(int(amount)))
        LootType.WEAPON:
            var inventory := actor.get_node_or_null("Inventory")
            if inventory != null and inventory.has_method("pickup_weapon"):
                restored = 1.0 if inventory.pickup_weapon(display_name.to_lower()) else 0.0
    if restored <= 0.0:
        return false
    _collected = true
    return true

func _on_body_entered(body: Node3D) -> void:
    if apply_to(body):
        queue_free()

func _build_visual() -> void:
    var mesh_instance := MeshInstance3D.new()
    var mesh := SphereMesh.new()
    mesh.radius = 0.42
    mesh.height = 0.84
    mesh_instance.mesh = mesh
    var material := StandardMaterial3D.new()
    material.albedo_color = _loot_color()
    material.emission_enabled = true
    material.emission = _loot_color() * 0.35
    material.roughness = 0.38
    mesh_instance.material_override = material
    add_child(mesh_instance)

    var collision := CollisionShape3D.new()
    var shape := SphereShape3D.new()
    shape.radius = 0.95
    collision.shape = shape
    add_child(collision)

func _loot_color() -> Color:
    match loot_type:
        LootType.HEALTH:
            return Color(0.28, 0.88, 0.48)
        LootType.SHIELD:
            return Color(0.28, 0.72, 1.0)
        LootType.AMMO:
            return Color(1.0, 0.72, 0.22)
        LootType.WEAPON:
            return Color(0.82, 0.42, 1.0)
    return Color.WHITE
