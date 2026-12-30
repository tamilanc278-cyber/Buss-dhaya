extends Node3D

var bus: MeshInstance3D
var speed = 0.0
var steer = 0.0
var gas = false
var brake = false
var gear = 1
var label: Label
var gear_btn: Button

func _ready():
    var ground = MeshInstance3D.new()
    var g = BoxMesh.new()
    g.size = Vector3(3000, 0.1, 3000)
    ground.mesh = g
    ground.position.y = -0.1
    add_child(ground)

    var road = MeshInstance3D.new()
    var r = BoxMesh.new()
    r.size = Vector3(8, 0.1, 2000)
    road.mesh = r
    add_child(road)

    bus = MeshInstance3D.new()
    var box = BoxMesh.new()
    box.size = Vector3(2.4, 2.8, 10)
    bus.mesh = box
    bus.position = Vector3(0, 1.5, 0)
    add_child(bus)

    var cam = Camera3D.new()
    cam.position = Vector3(0, 5, 14)
    cam.rotation_degrees = Vector3(-10, 0, 0)
    bus.add_child(cam)

    var light = DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-50, 30, 0)
    add_child(light)

    var ui = CanvasLayer.new()
    add_child(ui)

    label = Label.new()
    label.position = Vector2(540, 20)
    label.add_theme_font_size_override("font_size", 40)
    ui.add_child(label)

    var left = make_btn(ui, "<", Vector2(30, 520))
    left.button_down.connect(func(): steer = 1.0)
    left.button_up.connect(func(): steer = 0.0)

    var right = make_btn(ui, ">", Vector2(230, 520))
    right.button_down.connect(func(): steer = -1.0)
    right.button_up.connect(func(): steer = 0.0)

    var gas_btn = make_btn(ui, "GAS", Vector2(1070, 520))
    gas_btn.button_down.connect(func(): gas = true)
    gas_btn.button_up.connect(func(): gas = false)

    var brake_btn = make_btn(ui, "BRAKE", Vector2(870, 520))
    brake_btn.button_down.connect(func(): brake = true)
    brake_btn.button_up.connect(func(): brake = false)

    gear_btn = make_btn(ui, "D", Vector2(1070, 320))
    gear_btn.pressed.connect(change_gear)

func change_gear():
    if abs(speed) < 1.0:
        gear = -gear
        gear_btn.text = "D" if gear == 1 else "R"

func make_btn(parent, txt, pos):
    var b = Button.new()
    b.text = txt
    b.position = pos
    b.size = Vector2(170, 170)
    b.add_theme_font_size_override("font_size", 36)
    parent.add_child(b)
    return b

func _process(delta):
    if gas:
        speed += gear * 10.0 * delta
    else:
        speed = move_toward(speed, 0.0, 3.0 * delta)
    if brake:
        speed = move_toward(speed, 0.0, 25.0 * delta)
    speed = clamp(speed, -8.0, 30.0)
    bus.rotate_y(steer * delta * 0.7 * clamp(speed / 10.0, -1.0, 1.0))
    bus.translate(Vector3(0, 0, -speed * delta))
    label.text = str(int(abs(speed) * 3.6)) + " km/h"
