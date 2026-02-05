extends Area2D
class_name Hurtbox

@export var health_node_path: NodePath

var health

func _ready():
    health = get_node(health_node_path)
    connect("area_entered", _on_area_entered)

func _on_area_entered(area):
    if area is Hitbox:
        health.take_damage(area.damage)
