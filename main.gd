extends Node3D

var bus: MeshInstance3D

func _ready():
var road = MeshInstance3D.new()
var plane = BoxMesh.new()
plane.size = Vector3(6, 0.1, 400)
road.mesh = plane
add_child(road)

bus = MeshInstance3D.new()
var box = BoxMesh.new()
box.size = Vector3(2.4, 2.8, 10)
bus.mesh = box
bus.position = Vector3(0, 1.5, 0)
add_child(bus)

var cam = Camera3D.new()
cam.position = Vector3(0, 4, 14)
bus.add_child(cam)

var light = DirectionalLight3D.new()
light.rotation_degrees = Vector3(-50, 30, 0)
add_child(light)

func _process(delta):
bus.position.z -= 15.0 * delta
