extends Node3D
## Block World: a block-building sandbox on a small island. Build freely with
## blocks and one-tap "magic" buildings, bounce on trampolines, blow things up,
## and fight waves of cube monsters with a sword, a blaster and bombs.
## The whole scene, the textures and the sounds are built from code.

const SX := 192
const SZ := 192
const SY := 56
const CH := 16
const NCX := 12
const NCZ := 12
const SEA := 19
const GRAVITY := 26.0
const JUMP := 8.4
const WALK := 5.2
const FLY := 11.0
const PW := 0.3
const PH := 1.7
const EYE := 1.5
const REACH := 8.0
const MAX_HP := 10
## "No finger here." A phone may number its touches with any 32-bit value, negative ones
## included, so the marker has to be a number no touch can have.
const NO_TOUCH := -99999999999
const DAY_LEN := 300.0
const SAVE_PATH := "user://block-world.dat"
const T := 1.0 / 16.0

const AIR := 0
const GRASS := 1
const DIRT := 2
const STONE := 3
const SAND := 4
const LOG := 5
const LEAVES := 6
const PLANKS := 7
const BRICK := 8
const SBRICK := 9
const GLASS := 10
const WATER := 11
const SNOW := 12
const RED := 13
const ORANGE := 14
const YELLOW := 15
const GREEN := 16
const BLUE := 17
const PURPLE := 18
const PINK := 19
const BLACK := 20
const LAMP := 21
const BOOM := 22
const TRAMP := 23
const RAINBOW := 24
const GOLD := 25
const GEM := 26
const BEDROCK := 27
const MAGMA := 28
const ICE := 29
const CACTUS := 30
const ORE_GOLD := 31
const ORE_GEM := 32
const ANCIENT := 33
const CHEST := 34
const CANNON := 35
const FIREWORK := 36
const PET := 400

# Items that are not blocks: one-tap buildings and weapons.
const ST_HOUSE := 100
const ST_TOWER := 101
const ST_TREE := 102
const ST_RAINBOW := 103
const ST_PYRAMID := 104
const W_SWORD := 200
const W_BLASTER := 201
const W_BOMB := 202
const W_PICK := 203
const W_HAMMER := 204
const W_FREEZE := 205
const W_ROCKET := 206
const W_BOLT := 207
const W_HOOK := 208
const W_PAINT := 209
const V_CAR := 300
const V_PLANE := 301
const V_BOAT := 302
const V_DRAGON := 303
const V_HORSE := 304

const NAMES := {
	GRASS: "דשא", DIRT: "אדמה", STONE: "אבן", SAND: "חול", LOG: "גזע", LEAVES: "עלים",
	PLANKS: "קרשים", BRICK: "לבנים", SBRICK: "אבני חומה", GLASS: "זכוכית", WATER: "מים",
	SNOW: "שלג", RED: "אדום", ORANGE: "כתום", YELLOW: "צהוב", GREEN: "ירוק", BLUE: "כחול",
	PURPLE: "סגול", PINK: "ורוד", BLACK: "שחור", LAMP: "מנורה", BOOM: "קוביית נפץ",
	TRAMP: "טרמפולינה", RAINBOW: "קשת", GOLD: "זהב", GEM: "יהלום",
	MAGMA: "מגמה לוהטת", ICE: "קרח", CACTUS: "קקטוס",
	CANNON: "תותח – עומדים עליו ועפים רחוק עם מצנח", FIREWORK: "זיקוק – מניחים והוא עף ומתפוצץ בצבעים",
	PET: "כלב רובוט – הולך איתכם ונושך מפלצות",
	ORE_GOLD: "עפרת זהב", ORE_GEM: "עפרת יהלום", ANCIENT: "אבן עתיקה", CHEST: "תיבת אוצר",
	ST_HOUSE: "קסם: בית", ST_TOWER: "קסם: מגדל", ST_TREE: "קסם: עץ ענק",
	ST_RAINBOW: "קסם: קשת בענן", ST_PYRAMID: "קסם: פירמידה",
	W_PICK: "מכוש – חופרים ושוברים", W_SWORD: "חרב", W_BLASTER: "רובה קסם", W_BOMB: "פצצה",
	W_HAMMER: "פטיש ענק – מעיף את כל מי שקרוב", W_FREEZE: "קרן קרח – מקפיאה אויבים",
	W_ROCKET: "משגר טילים – מתפוצץ בלי לשבור קוביות", W_BOLT: "מטה ברק – ברק שקופץ בין אויבים",
	W_HOOK: "וו טיפוס – יורים על קיר ועפים אליו", W_PAINT: "רובה צבע – צובע קוביות ומפלצות",
	V_DRAGON: "דרקון – עפים עליו ויורקים אש", V_HORSE: "סוס – דוהר מהר וקופץ מעל מכשולים",
	V_CAR: "מכונית – נוסעים ודורסים מפלצות", V_PLANE: "מטוס – טסים בשמיים", V_BOAT: "סירה – שטים על המים",
}
const SHORT := {
	ST_HOUSE: "בית", ST_TOWER: "מגדל", ST_TREE: "עץ ענק", ST_RAINBOW: "קשת בענן",
	ST_PYRAMID: "פירמידה", W_HOOK: "וו טיפוס", W_PAINT: "רובה צבע", V_DRAGON: "דרקון", V_HORSE: "סוס", CANNON: "תותח", FIREWORK: "זיקוק", PET: "כלב רובוט", V_CAR: "מכונית", V_PLANE: "מטוס", V_BOAT: "סירה", W_PICK: "מכוש", W_HAMMER: "פטיש ענק", W_FREEZE: "קרן קרח", W_ROCKET: "טילים", W_BOLT: "מטה ברק", BOOM: "נפץ", SBRICK: "חומה", TRAMP: "טרמפולינה", W_BLASTER: "רובה",
}
const COLORS := {
	GRASS: Color(0.36, 0.72, 0.25), DIRT: Color(0.55, 0.38, 0.22), STONE: Color(0.55, 0.56, 0.6),
	SAND: Color(0.93, 0.86, 0.6), LOG: Color(0.45, 0.3, 0.16), LEAVES: Color(0.2, 0.55, 0.2),
	PLANKS: Color(0.8, 0.6, 0.35), BRICK: Color(0.75, 0.3, 0.24), SBRICK: Color(0.62, 0.63, 0.66),
	GLASS: Color(0.75, 0.92, 1.0), WATER: Color(0.2, 0.5, 0.95), SNOW: Color(0.96, 0.97, 1.0),
	RED: Color(0.9, 0.2, 0.2), ORANGE: Color(0.98, 0.55, 0.15), YELLOW: Color(1.0, 0.86, 0.2),
	GREEN: Color(0.25, 0.8, 0.3), BLUE: Color(0.2, 0.45, 0.95), PURPLE: Color(0.6, 0.3, 0.85),
	PINK: Color(1.0, 0.55, 0.75), BLACK: Color(0.14, 0.14, 0.17), LAMP: Color(1.0, 0.92, 0.55),
	BOOM: Color(0.9, 0.22, 0.15), TRAMP: Color(0.2, 0.5, 0.95), RAINBOW: Color(1, 1, 1),
	GOLD: Color(1.0, 0.8, 0.2), GEM: Color(0.3, 0.9, 0.95), BEDROCK: Color(0.25, 0.25, 0.28),
	MAGMA: Color(1.0, 0.45, 0.1), ICE: Color(0.7, 0.88, 1.0), CACTUS: Color(0.2, 0.6, 0.25),
	CANNON: Color(0.3, 0.32, 0.38), FIREWORK: Color(0.95, 0.25, 0.3),
	ORE_GOLD: Color(1.0, 0.8, 0.2), ORE_GEM: Color(0.3, 0.9, 0.95), ANCIENT: Color(0.3, 0.38, 0.42), CHEST: Color(0.6, 0.38, 0.18),
}
const RAINBOW_IDS := [RED, ORANGE, YELLOW, GREEN, BLUE, PURPLE]
const PALETTE := [
	W_PICK, W_SWORD, W_BLASTER, W_BOMB, W_HAMMER, W_FREEZE, W_ROCKET, W_BOLT, W_HOOK, W_PAINT, BOOM, TRAMP,
	V_CAR, V_PLANE, V_BOAT, V_DRAGON, V_HORSE, LAMP, ST_HOUSE, ST_TOWER, ST_TREE, ST_RAINBOW, ST_PYRAMID, GRASS, DIRT, STONE, SAND,
	LOG, LEAVES, PLANKS, BRICK, SBRICK, GLASS, WATER, SNOW, GOLD, GEM,
	RAINBOW, BLACK, MAGMA, ICE, CACTUS, CANNON, FIREWORK, PET,
	RED, ORANGE, YELLOW, GREEN, BLUE, PURPLE, PINK,
]
const PAL_COLS := 11
const PRICES := {
	W_BLASTER: 30, W_BOMB: 40, W_HAMMER: 60, W_FREEZE: 80, W_ROCKET: 120, W_BOLT: 150,
	V_CAR: 40, V_BOAT: 40, V_PLANE: 120, V_DRAGON: 200, V_HORSE: 60, W_HOOK: 70, W_PAINT: 35,
	ST_TREE: 20, ST_HOUSE: 30, ST_RAINBOW: 40, ST_TOWER: 50, ST_PYRAMID: 60,
	CANNON: 50, FIREWORK: 15, PET: 80,
	BOOM: 25, TRAMP: 20, LAMP: 15, RAINBOW: 20, GOLD: 30, GEM: 40, MAGMA: 30, ICE: 20, CACTUS: 20,
}
const WORLD_NAMES := ["האחו הירוק", "מדבר החולות", "ארץ השלג", "הר הגעש"]
const MISSIONS := [
	["בנו 5 קוביות", "placed", 5, 15],
	["חפרו 5 קוביות עם המכוש", "dug", 5, 15],
	["אספו 3 מטבעות שמרחפים בעולם", "coins", 3, 15],
	["נצחו 3 מפלצות", "kills", 3, 20],
	["קנו משהו בחנות (פותחים עם +)", "bought", 1, 20],
	["מצאו כוכב זהב – עקבו אחרי החץ", "stars", 1, 40],
	["מצאו אוצר: חפרו מתחת ל-X האדום ועברו את המבוך", "treasure", 1, 60],
	["נצחו גל 3 של מפלצות", "wave", 3, 40],
	["קנו רכב וסעו בו 100 צעדים", "drive", 100, 40],
	["בנו בניין קסם", "stamps", 1, 25],
	["מצאו 3 כוכבי זהב", "stars", 3, 60],
	["נצחו 25 מפלצות", "kills", 25, 60],
	["מצאו את כל 5 הכוכבים", "stars", 5, 100],
	["נצחו את מלך המפלצות", "kings", 1, 150],
	["עברו בשער לעולם חדש", "worlds", 1, 50],
]

const DIRS := [Vector3i(1, 0, 0), Vector3i(-1, 0, 0), Vector3i(0, 1, 0), Vector3i(0, -1, 0), Vector3i(0, 0, 1), Vector3i(0, 0, -1)]
# Four corners of each face: top-left, top-right, bottom-right, bottom-left as seen from outside.
const CORN := [
	Vector3i(1, 1, 1), Vector3i(1, 1, 0), Vector3i(1, 0, 0), Vector3i(1, 0, 1),
	Vector3i(0, 1, 0), Vector3i(0, 1, 1), Vector3i(0, 0, 1), Vector3i(0, 0, 0),
	Vector3i(0, 1, 0), Vector3i(1, 1, 0), Vector3i(1, 1, 1), Vector3i(0, 1, 1),
	Vector3i(0, 0, 1), Vector3i(1, 0, 1), Vector3i(1, 0, 0), Vector3i(0, 0, 0),
	Vector3i(0, 1, 1), Vector3i(1, 1, 1), Vector3i(1, 0, 1), Vector3i(0, 0, 1),
	Vector3i(1, 1, 0), Vector3i(0, 1, 0), Vector3i(0, 0, 0), Vector3i(1, 0, 0),
]
const FACE_TILE := [1, 1, 0, 2, 1, 1]
const SHADE := [0.86, 0.86, 1.0, 0.6, 0.74, 0.74]
const AOL := [0.5, 0.68, 0.85, 1.0]
const UVX := [0.002, 0.998, 0.998, 0.002]
const UVY := [0.002, 0.002, 0.998, 0.998]

const WATER_SHADER := "
shader_type spatial;
render_mode unshaded, cull_disabled;
uniform vec3 tint = vec3(1.0);
varying vec3 wp;
void vertex() {
	wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}
void fragment() {
	float wave = sin(wp.x * 1.3 + TIME * 1.4) * sin(wp.z * 1.1 - TIME * 1.1);
	float spark = smoothstep(0.8, 1.0, sin(wp.x * 0.7 + wp.z * 0.9 + TIME * 0.8));
	ALBEDO = (vec3(0.14, 0.44, 0.9) + wave * 0.05 + spark * 0.14) * tint;
	ALPHA = 0.7;
}
"

const BLOCK_SHADER := "
shader_type spatial;
render_mode unshaded;
uniform sampler2D atlas : source_color, filter_nearest, repeat_disable;
uniform vec3 tint = vec3(1.0);
void fragment() {
	vec4 t = texture(atlas, UV);
	if (t.a < 0.5) { discard; }
	ALBEDO = t.rgb * COLOR.rgb * mix(tint, vec3(1.0), COLOR.a);
}
"

enum State { LOADING, PLAY }


class Mob:
	var node: Node3D
	var mat: StandardMaterial3D
	var base: Color
	var pos: Vector3
	var vel := Vector3.ZERO
	var hp := 3
	var size := 0.9
	var speed := 3.2
	var hop_t := 0.5
	var flash := 0.0
	var ground := false
	var stuck := false
	var squash := 1.0
	var kind := 0
	var hurts := 1
	var frozen := 0.0
	var shoot_t := 2.0
	var fuse := -1.0
	var summon := 7.0
	var legs: Array[Node3D] = []
	var arms: Array[Node3D] = []
	var walk := 0.0


class Shot:
	var node: Node3D
	var pos: Vector3
	var vel: Vector3
	var kind := 0   # 0 blaster, 1 bomb, 2 ice, 3 rocket, 4 a monster's fireball
	var life := 3.0
	var tint := 0


class Veh:
	var node: Node3D
	var kind := 0   # 0 car, 1 plane, 2 boat
	var pos: Vector3
	var yaw := 0.0
	var speed := 0.0
	var vy := 0.0
	var ground := false
	var spin: Array[Node3D] = []


class Bit:
	var node: MeshInstance3D
	var vel: Vector3
	var life := 0.6


class Fuse:
	var p: Vector3i
	var t := 2.5
	var node: MeshInstance3D


## Everything flat on the screen is drawn here, and it also answers "what is under this point?".
class Hud:
	extends Control
	var S := 66.0
	const GAP := 6.0
	var g
	var font: Font
	var sb_slot := StyleBoxFlat.new()
	var sb_sel := StyleBoxFlat.new()
	var sb_panel := StyleBoxFlat.new()
	var sb_btn := StyleBoxFlat.new()
	var sb_info := StyleBoxFlat.new()

	func _init() -> void:
		for sb: StyleBoxFlat in [sb_slot, sb_sel, sb_panel, sb_btn, sb_info]:
			sb.set_corner_radius_all(16)
			sb.shadow_size = 8
			sb.shadow_color = Color(0, 0, 0, 0.3)
			sb.shadow_offset = Vector2(0, 3)
			sb.anti_aliasing = true
		sb_info.bg_color = Color(0.05, 0.07, 0.16, 0.62)
		sb_info.shadow_size = 0
		sb_slot.bg_color = Color(0.05, 0.07, 0.16, 0.72)
		sb_slot.set_border_width_all(2)
		sb_slot.border_color = Color(1, 1, 1, 0.28)
		sb_sel.bg_color = Color(0.16, 0.2, 0.4, 0.92)
		sb_sel.set_border_width_all(4)
		sb_sel.border_color = Color(1.0, 0.85, 0.3)
		sb_panel.bg_color = Color(0.1, 0.11, 0.25, 0.94)
		sb_panel.set_border_width_all(4)
		sb_panel.border_color = Color(1, 1, 1, 0.5)
		sb_btn.bg_color = Color(0.2, 0.3, 0.7, 0.85)
		sb_btn.set_border_width_all(3)
		sb_btn.border_color = Color(1, 1, 1, 0.6)

	func slot_rect(i: int) -> Rect2:
		S = 84.0 if g.touch_mode else 66.0
		var w := 10.0 * (S + GAP) - GAP
		return Rect2((size.x - w) * 0.5 + i * (S + GAP), size.y - S - 14.0, S, S)

	func mode_rect() -> Rect2:
		return Rect2(size.x * 0.5 - 130.0, 14.0, 260.0, 60.0)

	func fly_rect() -> Rect2:
		return Rect2(size.x - 170.0, 14.0, 156.0, 56.0)

	func view_rect() -> Rect2:
		return Rect2(size.x - 170.0, 80.0, 156.0, 50.0)

	func undo_rect() -> Rect2:
		return Rect2(size.x - 340.0, 14.0, 156.0, 56.0)

	func ride_rect() -> Rect2:
		return Rect2(size.x * 0.5 - 150.0, 86.0, 300.0, 58.0)

	func act_c() -> Vector2:
		return Vector2(size.x - 112.0, size.y - 205.0)

	func jump_c() -> Vector2:
		return Vector2(size.x - 100.0, size.y - 385.0)

	func down_c() -> Vector2:
		return Vector2(size.x - 245.0, size.y - 385.0)

	func stick_c() -> Vector2:
		return Vector2(160.0, size.y - 240.0)

	func panel_rect() -> Rect2:
		var s := Vector2(PAL_COLS * 88.0 + 40.0, 656.0)
		return Rect2((size - s) * 0.5, s)

	func cell_rect(i: int) -> Rect2:
		var p := panel_rect().position
		return Rect2(p.x + 20.0 + (i % PAL_COLS) * 88.0, p.y + 68.0 + (i / PAL_COLS) * 100.0, 88.0, 100.0)

	func pbtn_rect(k: int) -> Rect2:
		var p := panel_rect()
		var w := (p.size.x - 40.0 - 3 * 12.0) / 4.0
		return Rect2(p.position.x + 20.0 + k * (w + 12.0), p.end.y - 72.0, w, 54.0)

	func hit(p: Vector2) -> String:
		if g.palette_open:
			for i in PALETTE.size():
				if cell_rect(i).has_point(p):
					return "pal:%d" % i
			var names := ["new", "day", "mobs", "close"]
			for k in 4:
				if pbtn_rect(k).has_point(p):
					return names[k]
			return "panel" if panel_rect().has_point(p) else "close"
		for i in 10:
			if slot_rect(i).grow(3.0).has_point(p):
				return "plus" if i == 9 else "slot:%d" % i
		if g.touch_mode:
			if mode_rect().has_point(p):
				return "mode"
			if fly_rect().has_point(p):
				return "fly"
			if undo_rect().has_point(p):
				return "undo"
			if view_rect().has_point(p):
				return "view"
			if (g.riding != null or g.near_veh != null) and ride_rect().has_point(p):
				return "ride"
			if p.distance_to(act_c()) < 90.0:
				return "act"
			if p.distance_to(jump_c()) < 72.0:
				return "jump"
			if g._can_dive() and p.distance_to(down_c()) < 65.0:
				return "down"
		return ""

	func txt(c: Vector2, s: String, sz: int, col: Color) -> void:
		var t: String = g._h(s)
		var w := font.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, sz).x
		var p := Vector2(c.x - w * 0.5, c.y + sz * 0.35)
		draw_string_outline(font, p, t, HORIZONTAL_ALIGNMENT_LEFT, -1, sz, maxi(sz / 6, 3), Color(0.04, 0.04, 0.12, 0.85 * col.a))
		draw_string(font, p, t, HORIZONTAL_ALIGNMENT_LEFT, -1, sz, col)

	func btn(r: Rect2, s: String, col: Color) -> void:
		sb_btn.bg_color = col
		draw_style_box(sb_btn, r)
		txt(r.get_center(), s, 24, Color.WHITE)

	func item(r: Rect2, it: int) -> void:
		var c := r.get_center()
		var u := r.size.x
		if it < 100:
			if it == GLASS:
				draw_rect(r, Color(0.6, 0.85, 1.0, 0.5))
			var tile := it * 3 + 1
			draw_texture_rect_region(g.atlas, r, Rect2((tile % 16) * 16, (tile / 16) * 16, 16, 16))
			return
		if it >= 400:
			draw_rect(r, Color(0.15, 0.45, 0.35))
			draw_rect(Rect2(c + Vector2(-u * 0.26, -u * 0.2), Vector2(u * 0.52, u * 0.44)), Color(0.75, 0.8, 0.9))
			draw_rect(Rect2(c + Vector2(-u * 0.34, -u * 0.34), Vector2(u * 0.14, u * 0.2)), Color(0.5, 0.55, 0.65))
			draw_rect(Rect2(c + Vector2(u * 0.2, -u * 0.34), Vector2(u * 0.14, u * 0.2)), Color(0.5, 0.55, 0.65))
			draw_circle(c + Vector2(-u * 0.11, -u * 0.04), u * 0.06, Color(0.2, 0.9, 1.0))
			draw_circle(c + Vector2(u * 0.11, -u * 0.04), u * 0.06, Color(0.2, 0.9, 1.0))
			draw_rect(Rect2(c + Vector2(-u * 0.06, u * 0.08), Vector2(u * 0.12, u * 0.08)), Color(0.1, 0.1, 0.15))
			return
		if it >= 300:
			draw_rect(r, Color(0.1, 0.4, 0.5))
			if it == V_CAR:
				draw_rect(Rect2(c + Vector2(-u * 0.38, -u * 0.02), Vector2(u * 0.76, u * 0.22)), Color(0.9, 0.2, 0.2))
				draw_rect(Rect2(c + Vector2(-u * 0.2, -u * 0.22), Vector2(u * 0.4, u * 0.22)), Color(0.75, 0.92, 1.0))
				draw_circle(c + Vector2(-u * 0.22, u * 0.22), u * 0.11, Color(0.1, 0.1, 0.12))
				draw_circle(c + Vector2(u * 0.22, u * 0.22), u * 0.11, Color(0.1, 0.1, 0.12))
			elif it == V_PLANE:
				draw_rect(Rect2(c + Vector2(-u * 0.4, -u * 0.07), Vector2(u * 0.8, u * 0.16)), Color(0.95, 0.95, 1.0))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-u * 0.05, 0), c + Vector2(u * 0.12, 0), c + Vector2(-u * 0.12, u * 0.38), c + Vector2(-u * 0.24, u * 0.38)]), Color(0.2, 0.45, 0.95))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-u * 0.05, 0), c + Vector2(u * 0.12, 0), c + Vector2(-u * 0.12, -u * 0.38), c + Vector2(-u * 0.24, -u * 0.38)]), Color(0.2, 0.45, 0.95))
				draw_rect(Rect2(c + Vector2(-u * 0.42, -u * 0.2), Vector2(u * 0.08, u * 0.4)), Color(0.9, 0.2, 0.2))
			elif it == V_HORSE:
				draw_rect(Rect2(c + Vector2(-u * 0.3, -u * 0.08), Vector2(u * 0.5, u * 0.24)), Color(0.6, 0.38, 0.2))
				draw_rect(Rect2(c + Vector2(u * 0.12, -u * 0.34), Vector2(u * 0.16, u * 0.32)), Color(0.6, 0.38, 0.2))
				draw_rect(Rect2(c + Vector2(u * 0.16, -u * 0.38), Vector2(u * 0.26, u * 0.16)), Color(0.6, 0.38, 0.2))
				draw_rect(Rect2(c + Vector2(u * 0.06, -u * 0.36), Vector2(u * 0.07, u * 0.3)), Color(0.25, 0.15, 0.08))
				for hx in [-0.26, 0.12]:
					draw_rect(Rect2(c + Vector2(u * hx, u * 0.16), Vector2(u * 0.08, u * 0.24)), Color(0.45, 0.28, 0.14))
			elif it == V_DRAGON:
				draw_rect(Rect2(c + Vector2(-u * 0.3, -u * 0.02), Vector2(u * 0.5, u * 0.26)), Color(0.25, 0.7, 0.3))
				draw_rect(Rect2(c + Vector2(u * 0.14, -u * 0.26), Vector2(u * 0.26, u * 0.26)), Color(0.25, 0.7, 0.3))
				draw_colored_polygon(PackedVector2Array([c + Vector2(-u * 0.2, 0), c + Vector2(-u * 0.02, -u * 0.4), c + Vector2(u * 0.1, 0)]), Color(0.15, 0.5, 0.25))
				draw_circle(c + Vector2(u * 0.3, -u * 0.16), u * 0.05, Color(1.0, 0.9, 0.2))
				draw_colored_polygon(PackedVector2Array([c + Vector2(u * 0.4, -u * 0.08), c + Vector2(u * 0.48, 0.0), c + Vector2(u * 0.4, u * 0.06)]), Color(1.0, 0.5, 0.1))
			else:
				draw_colored_polygon(PackedVector2Array([c + Vector2(-u * 0.4, u * 0.08), c + Vector2(u * 0.4, u * 0.08), c + Vector2(u * 0.26, u * 0.32), c + Vector2(-u * 0.26, u * 0.32)]), Color(0.6, 0.38, 0.2))
				draw_line(c + Vector2(0, u * 0.08), c + Vector2(0, -u * 0.38), Color(0.4, 0.25, 0.12), u * 0.06)
				draw_colored_polygon(PackedVector2Array([c + Vector2(u * 0.04, -u * 0.36), c + Vector2(u * 0.34, 0), c + Vector2(u * 0.04, 0)]), Color.WHITE)
			return
		if it >= 200:
			draw_rect(r, Color(0.2, 0.35, 0.3) if it == W_PICK else Color(0.45, 0.12, 0.15))
			if it == W_PICK:
				draw_line(c + Vector2(-u * 0.28, u * 0.32), c + Vector2(u * 0.18, -u * 0.14), Color(0.7, 0.5, 0.25), u * 0.1)
				draw_arc(c + Vector2(-u * 0.02, u * 0.1), u * 0.42, -PI * 0.62, PI * 0.12, 10, Color(0.85, 0.88, 0.95), u * 0.12)
			elif it == W_SWORD:
				draw_line(c + Vector2(-u * 0.28, u * 0.28), c + Vector2(u * 0.3, -u * 0.3), Color(0.9, 0.93, 1.0), u * 0.13)
				draw_line(c + Vector2(-u * 0.3, u * 0.05), c + Vector2(-u * 0.05, u * 0.3), Color(1.0, 0.8, 0.2), u * 0.1)
			elif it == W_BLASTER:
				draw_rect(Rect2(c + Vector2(-u * 0.32, -u * 0.14), Vector2(u * 0.64, u * 0.2)), Color(0.3, 0.9, 1.0))
				draw_rect(Rect2(c + Vector2(-u * 0.3, 0), Vector2(u * 0.16, u * 0.28)), Color(0.2, 0.6, 0.8))
				draw_circle(c + Vector2(u * 0.36, -u * 0.04), u * 0.08, Color(1, 1, 0.6))
			elif it == W_HAMMER:
				draw_line(c + Vector2(-u * 0.26, u * 0.32), c + Vector2(u * 0.1, -u * 0.08), Color(0.7, 0.5, 0.25), u * 0.1)
				draw_set_transform(c + Vector2(u * 0.12, -u * 0.12), -PI * 0.25)
				draw_rect(Rect2(-u * 0.3, -u * 0.16, u * 0.6, u * 0.32), Color(0.75, 0.78, 0.85))
				draw_set_transform(Vector2.ZERO)
			elif it == W_FREEZE:
				draw_rect(Rect2(c + Vector2(-u * 0.32, -u * 0.14), Vector2(u * 0.6, u * 0.2)), Color(0.85, 0.95, 1.0))
				draw_rect(Rect2(c + Vector2(-u * 0.3, 0), Vector2(u * 0.16, u * 0.28)), Color(0.5, 0.7, 0.95))
				for a in 3:
					var v := Vector2.from_angle(a * PI / 3.0) * u * 0.12
					draw_line(c + Vector2(u * 0.3, -u * 0.04) - v, c + Vector2(u * 0.3, -u * 0.04) + v, Color.WHITE, 2.0)
			elif it == W_ROCKET:
				draw_rect(Rect2(c + Vector2(-u * 0.36, -u * 0.12), Vector2(u * 0.5, u * 0.24)), Color(0.4, 0.55, 0.3))
				draw_colored_polygon(PackedVector2Array([c + Vector2(u * 0.14, -u * 0.16), c + Vector2(u * 0.4, 0), c + Vector2(u * 0.14, u * 0.16)]), Color(0.95, 0.3, 0.2))
			elif it == W_BOLT:
				draw_polyline(PackedVector2Array([c + Vector2(u * 0.12, -u * 0.38), c + Vector2(-u * 0.14, -u * 0.02), c + Vector2(u * 0.1, -u * 0.02), c + Vector2(-u * 0.14, u * 0.38)]), Color(1.0, 0.9, 0.2), u * 0.1)
			elif it == W_HOOK:
				draw_line(c + Vector2(-u * 0.32, u * 0.32), c + Vector2(u * 0.1, -u * 0.1), Color(0.6, 0.45, 0.25), u * 0.07)
				draw_arc(c + Vector2(u * 0.1, -u * 0.1), u * 0.2, -PI * 0.9, PI * 0.35, 10, Color(0.85, 0.88, 0.95), u * 0.09)
			elif it == W_PAINT:
				draw_rect(Rect2(c + Vector2(-u * 0.32, -u * 0.14), Vector2(u * 0.5, u * 0.2)), Color(0.9, 0.9, 0.95))
				draw_rect(Rect2(c + Vector2(-u * 0.3, 0), Vector2(u * 0.16, u * 0.28)), Color(0.5, 0.5, 0.6))
				for k in 3:
					draw_circle(c + Vector2(u * 0.28, -u * 0.2 + k * u * 0.16), u * 0.08, COLORS[[RED, YELLOW, BLUE][k]])
			else:
				draw_circle(c + Vector2(0, u * 0.06), u * 0.26, Color(0.1, 0.1, 0.13))
				draw_line(c + Vector2(u * 0.1, -u * 0.18), c + Vector2(u * 0.24, -u * 0.34), Color(0.8, 0.6, 0.3), u * 0.06)
				draw_circle(c + Vector2(u * 0.26, -u * 0.36), u * 0.07, Color(1.0, 0.7, 0.1))
			return
		draw_rect(r, Color(0.36, 0.2, 0.62))
		match it:
			ST_HOUSE:
				draw_rect(Rect2(c + Vector2(-u * 0.25, -u * 0.02), Vector2(u * 0.5, u * 0.34)), COLORS[PLANKS])
				draw_colored_polygon(PackedVector2Array([c + Vector2(-u * 0.36, 0), c + Vector2(0, -u * 0.34), c + Vector2(u * 0.36, 0)]), COLORS[BRICK])
			ST_TOWER:
				draw_rect(Rect2(c + Vector2(-u * 0.16, -u * 0.26), Vector2(u * 0.32, u * 0.6)), COLORS[SBRICK])
				for k in 3:
					draw_rect(Rect2(c + Vector2(-u * 0.22 + k * u * 0.17, -u * 0.38), Vector2(u * 0.1, u * 0.14)), COLORS[SBRICK])
			ST_TREE:
				draw_rect(Rect2(c + Vector2(-u * 0.06, 0), Vector2(u * 0.12, u * 0.36)), COLORS[LOG])
				draw_circle(c + Vector2(0, -u * 0.1), u * 0.26, COLORS[LEAVES])
			ST_RAINBOW:
				for k in 4:
					draw_arc(c + Vector2(0, u * 0.28), u * (0.42 - k * 0.08), PI, TAU, 16, COLORS[[RED, YELLOW, GREEN, BLUE][k]], u * 0.08)
			ST_PYRAMID:
				draw_colored_polygon(PackedVector2Array([c + Vector2(-u * 0.38, u * 0.3), c + Vector2(0, -u * 0.32), c + Vector2(u * 0.38, u * 0.3)]), COLORS[SAND])

	func txtl(x: float, y: float, s: String, sz: int, col: Color) -> float:
		var t: String = g._h(s)
		var w := font.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, sz).x
		txt(Vector2(x + w * 0.5, y), s, sz, col)
		return w

	func star(c: Vector2, r: float, col: Color) -> void:
		var pts := PackedVector2Array()
		for i in 10:
			pts.append(c + Vector2.from_angle(-PI * 0.5 + i * PI / 5.0) * (r if i % 2 == 0 else r * 0.45))
		draw_colored_polygon(pts, col)

	func radar_c() -> Vector2:
		return Vector2(size.x - 78.0, 200.0) if g.touch_mode else Vector2(size.x - 92.0, 96.0)

	## A round map of what is near, turned so that ahead is up.
	func radar() -> void:
		if g.menu or g.palette_open:
			return
		var c := radar_c()
		var rad := 56.0 if g.touch_mode else 74.0
		draw_circle(c, rad + 4.0, Color(0.05, 0.07, 0.16, 0.62))
		draw_arc(c, rad + 4.0, 0, TAU, 40, Color(1, 1, 1, 0.35), 2.0, true)
		draw_arc(c, rad * 0.5, 0, TAU, 32, Color(1, 1, 1, 0.12), 1.0, true)
		var f := Vector2(-sin(g.yaw), -cos(g.yaw))
		var marks: Array = []
		for i in g.star_pos.size():
			if not g.star_got[i]:
				marks.append([g.star_pos[i], Color(1.0, 0.85, 0.2), 1])
		for v: Dictionary in g.vaults:
			if not v["got"]:
				marks.append([v["mark"], Color(1.0, 0.35, 0.3), 2])
		if g.portal_pos != Vector3.INF:
			marks.append([g.portal_pos, Color(0.8, 0.5, 1.0), 1])
		for veh in g.vehicles:
			if veh != g.riding:
				marks.append([veh.pos, Color(0.4, 0.9, 1.0), 0])
		for m in g.mobs:
			marks.append([m.pos, Color(1.0, 0.85, 0.2) if m.kind == 10 else Color(1.0, 0.25, 0.25), 0])
		for mk: Array in marks:
			var to: Vector3 = mk[0] - g.pos
			var p := Vector2(to.x * -f.y + to.z * f.x, -(to.x * f.x + to.z * f.y)) * (rad / 64.0)
			var far := p.length() > rad
			if far:
				p = p.normalized() * rad
			var at := c + p
			if mk[2] == 1:
				star(at, 9.0 if not far else 6.0, mk[1])
			elif mk[2] == 2:
				draw_line(at + Vector2(-5, -5), at + Vector2(5, 5), mk[1], 3.0)
				draw_line(at + Vector2(-5, 5), at + Vector2(5, -5), mk[1], 3.0)
			else:
				draw_circle(at, 4.5 if not far else 3.0, mk[1])
		draw_colored_polygon(PackedVector2Array([c + Vector2(0, -9), c + Vector2(7, 7), c + Vector2(0, 3), c + Vector2(-7, 7)]), Color.WHITE)

	func heart(c: Vector2, r: float, col: Color) -> void:
		draw_circle(c + Vector2(-r * 0.5, -r * 0.3), r * 0.55, col)
		draw_circle(c + Vector2(r * 0.5, -r * 0.3), r * 0.55, col)
		draw_colored_polygon(PackedVector2Array([c + Vector2(-r, -r * 0.05), c + Vector2(r, -r * 0.05), c + Vector2(0, r)]), col)

	func _draw() -> void:
		if g.state == State.LOADING:
			draw_rect(Rect2(Vector2.ZERO, size), Color(0.25, 0.55, 0.95))
			txt(size * 0.5 - Vector2(0, 70), "עולם הקוביות", 72, Color(1, 0.9, 0.4))
			txt(size * 0.5 + Vector2(0, 10), "בונים את העולם...", 30, Color.WHITE)
			var bar := Rect2(size.x * 0.5 - 220, size.y * 0.5 + 50, 440, 26)
			draw_rect(bar, Color(0, 0, 0, 0.35))
			draw_rect(Rect2(bar.position, Vector2(bar.size.x * g.load_progress, bar.size.y)), Color(1, 0.9, 0.4))
			return
		if g.under_water:
			draw_rect(Rect2(Vector2.ZERO, size), Color(0.1, 0.35, 0.8, 0.4))
		if g.hurt_flash > 0.0:
			draw_rect(Rect2(Vector2.ZERO, size), Color(1, 0, 0, 0.35 * g.hurt_flash))
		if not g.palette_open and not g.menu:
			var c := size * 0.5
			draw_line(c - Vector2(12, 0), c + Vector2(12, 0), Color(0, 0, 0, 0.6), 5)
			draw_line(c - Vector2(0, 12), c + Vector2(0, 12), Color(0, 0, 0, 0.6), 5)
			draw_line(c - Vector2(10, 0), c + Vector2(10, 0), Color.WHITE, 2)
			draw_line(c - Vector2(0, 10), c + Vector2(0, 10), Color.WHITE, 2)

		# Hearts, world, coins, stars, the way to the next goal, and the mission.
		draw_style_box(sb_info, Rect2(8.0, 12.0, 380.0, 152.0))
		if g.mobs_on:
			var hstep := minf(30.0, 340.0 / g.max_hp)
			for i in g.max_hp:
				heart(Vector2(34 + i * hstep, 31), minf(12.0, hstep * 0.42), Color(0.95, 0.15, 0.2) if i < g.hp else Color(0, 0, 0, 0.45))
		draw_rect(Rect2(24, 54, 250, 6), Color(0, 0, 0, 0.45))
		draw_rect(Rect2(24, 54, 250.0 * g.xp / (g.level * 6), 6), Color(0.5, 0.9, 1.0))
		txtl(284, 58, "רמה %d" % g.level, 17, Color(0.6, 0.95, 1.0))
		txtl(22, 78, "עולם %d: %s  ·  גל %d%s" % [g.world_no, WORLD_NAMES[(g.world_no - 1) % 4], g.wave, "  ·  לילה" if g.night else ""], 21, Color.WHITE)
		radar()
		draw_circle(Vector2(36, 108), 13, Color(0.75, 0.5, 0.05))
		draw_circle(Vector2(36, 108), 10, Color(1.0, 0.85, 0.2))
		var cw := txtl(58, 108, str(g.coins), 26, Color(1.0, 0.9, 0.4))
		var sx := 58.0 + cw + 34.0
		star(Vector2(sx, 108), 15, Color(1.0, 0.85, 0.2))
		var sw := txtl(sx + 22, 108, "%d/5" % g._stars_here(), 26, Color(1.0, 0.9, 0.4))
		var goal: Vector3 = g._goal_pos()
		if goal != Vector3.INF and not g.menu:
			var to: Vector3 = goal - g.pos
			var f := Vector2(-sin(g.yaw), -cos(g.yaw))
			var ang := atan2(to.x * f.y * -1.0 + to.z * f.x, to.x * f.x + to.z * f.y)
			var ac2 := Vector2(sx + 22 + sw + 40, 108)
			draw_circle(ac2, 20, Color(0, 0, 0, 0.45))
			draw_set_transform(ac2, ang)
			draw_colored_polygon(PackedVector2Array([Vector2(0, -16), Vector2(11, 11), Vector2(0, 5), Vector2(-11, 11)]), Color(0.8, 0.5, 1.0) if g.portal_pos != Vector3.INF else Color(1.0, 0.85, 0.2))
			draw_set_transform(Vector2.ZERO)
			txtl(ac2.x + 28, 108, "%d צעדים" % int(Vector2(to.x, to.z).length()), 20, Color.WHITE)
		draw_rect(Rect2(24, 134, 24, 18), Color(0.6, 0.38, 0.18))
		draw_rect(Rect2(24, 140, 24, 3), Color(1.0, 0.85, 0.2))
		var tw := txtl(58, 144, "אוצרות %d/%d" % [g._vaults_got(), g.vaults.size()], 21, Color(1.0, 0.8, 0.6))
		var tre: Vector3 = g._treasure_pos()
		if tre != Vector3.INF and not g.menu:
			var to2: Vector3 = tre - g.pos
			var f2 := Vector2(-sin(g.yaw), -cos(g.yaw))
			var tc := Vector2(58 + tw + 30, 144)
			draw_circle(tc, 16, Color(0, 0, 0, 0.45))
			draw_set_transform(tc, atan2(to2.x * f2.y * -1.0 + to2.z * f2.x, to2.x * f2.x + to2.z * f2.y))
			draw_colored_polygon(PackedVector2Array([Vector2(0, -13), Vector2(9, 9), Vector2(0, 4), Vector2(-9, 9)]), Color(1.0, 0.35, 0.3))
			draw_set_transform(Vector2.ZERO)
			txtl(tc.x + 24, 144, "%d צעדים" % int(Vector2(to2.x, to2.z).length()), 19, Color.WHITE)
		if not g.menu:
			var ms: Array = g._mission()
			var mt := "משימה: %s (%d/%d)" % [ms[0], mini(int(g.stats.get(ms[1], 0)), ms[2]), ms[2]]
			var mw := font.get_string_size(g._h(mt), HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
			draw_style_box(sb_info, Rect2(8.0, 170.0, mw + 28.0, 38.0))
			txtl(22, 189, mt, 21, Color(0.6, 1.0, 0.7))
			var by := 216.0
			for buff: Array in [[g.speed_t, "מהירות על", Color(0.4, 0.95, 1.0)], [g.power_t, "כוח על", Color(0.85, 0.55, 1.0)]]:
				if buff[0] > 0.0:
					var bt := "%s  %d" % [buff[1], ceili(buff[0])]
					var bw := font.get_string_size(g._h(bt), HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x
					draw_style_box(sb_info, Rect2(8.0, by, bw + 28.0, 38.0))
					txtl(22, by + 19.0, bt, 22, buff[2])
					by += 44.0

		# Hotbar.
		for i in 10:
			var r := slot_rect(i)
			if i == g.sel:
				# The chosen slot stands a little taller than the rest.
				r = r.grow(6.0)
				r.position.y -= 8.0
			draw_style_box(sb_sel if i == g.sel else sb_slot, r)
			if i == 9:
				txt(r.get_center(), "+", 48, Color(1, 0.9, 0.4))
			else:
				item(r.grow(-9.0), g.hotbar[i])
				if not g.touch_mode:
					draw_string(font, r.position + Vector2(6, 18), str(i + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color(1, 1, 1, 0.8))
		if g.toast_t > 0.0:
			var tt: String = g._h(g.toast)
			var tw2 := font.get_string_size(tt, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x
			var ta := minf(g.toast_t * 2.0, 1.0)
			sb_info.bg_color.a = 0.62 * ta
			draw_style_box(sb_info, Rect2(size.x * 0.5 - tw2 * 0.5 - 22.0, size.y - S - 84.0, tw2 + 44.0, 48.0))
			sb_info.bg_color.a = 0.62
			txt(Vector2(size.x * 0.5, size.y - S - 60.0), g.toast, 28, Color(1, 1, 1, ta))
		if g.big_t > 0.0:
			txt(Vector2(size.x * 0.5, size.y * 0.3), g.big, 60, Color(1, 0.9, 0.3, minf(g.big_t * 2.0, 1.0)))

		if not g.menu and not g.palette_open:
			if g.riding != null:
				btn(ride_rect(), "יורדים מהרכב" if g.touch_mode else "R – יורדים מהרכב", Color(0.1, 0.5, 0.6, 0.9))
				# How to fly it stays on screen for as long as the ride lasts.
				var how := ""
				if g.riding.kind == 3:
					how = "חץ למעלה – עולים  ·  חץ למטה – יורדים  ·  הכפתור הכתום – אש" if g.touch_mode else "רווח – עולים  ·  Shift – יורדים  ·  רווח פעמיים או קליק – כדור אש"
				elif g.riding.kind == 1:
					how = "חץ למעלה – עולים  ·  חץ למטה – יורדים" if g.touch_mode else "רווח – עולים  ·  Shift – יורדים"
				if how != "":
					var hw := font.get_string_size(g._h(how), HORIZONTAL_ALIGNMENT_LEFT, -1, 21).x
					draw_style_box(sb_info, Rect2(size.x * 0.5 - hw * 0.5 - 16.0, 152.0, hw + 32.0, 38.0))
					txt(Vector2(size.x * 0.5, 171.0), how, 21, Color(1, 1, 0.6))
			elif g.near_veh != null:
				btn(ride_rect(), "עולים לרכב" if g.touch_mode else "R – עולים לרכב", Color(0.1, 0.5, 0.6, 0.9))
		if g.touch_mode:
			var held: int = g.hotbar[g.sel]
			if held >= 300:
				btn(mode_rect(), "רכב", Color(0.1, 0.5, 0.6, 0.85))
			elif held == W_PICK:
				btn(mode_rect(), "חופרים", Color(0.8, 0.35, 0.1, 0.85))
			elif held >= 200:
				btn(mode_rect(), "נלחמים!", Color(0.75, 0.2, 0.25, 0.85))
			elif held >= 100:
				btn(mode_rect(), "קסם!", Color(0.5, 0.25, 0.75, 0.85))
			else:
				btn(mode_rect(), "בונים", Color(0.15, 0.6, 0.25, 0.85))
			btn(fly_rect(), "הולכים" if g.flying else "עפים", Color(0.2, 0.3, 0.7, 0.8))
			btn(undo_rect(), "ביטול", Color(0.2, 0.3, 0.7, 0.8))
			btn(view_rect(), "מבט", Color(0.2, 0.3, 0.7, 0.8))
			var held2: int = g.hotbar[g.sel]
			var ac := act_c()
			var acol := Color(0.15, 0.6, 0.25, 0.75)
			var aword := "בנה"
			if held2 >= 300:
				acol = Color(0.1, 0.5, 0.6, 0.8)
				aword = "רכב"
			elif held2 == W_PICK:
				acol = Color(0.8, 0.35, 0.1, 0.75)
				aword = "חפור"
			elif held2 >= 200:
				acol = Color(0.8, 0.15, 0.2, 0.8)
				aword = "תקוף!"
			elif held2 >= 100:
				acol = Color(0.5, 0.25, 0.75, 0.8)
				aword = "קסם"
			if g.riding != null and g.riding.kind == 3:
				# On the dragon the button breathes fire, whatever is in the hand.
				acol = Color(1.0, 0.45, 0.1, 0.9)
				aword = "אש!"
			draw_circle(ac, 84 if g.act_touch == NO_TOUCH else 76, acol)
			draw_arc(ac, 84, 0, TAU, 40, Color(1, 1, 1, 0.7), 5, true)
			txt(ac, aword, 32, Color.WHITE)
			var jc := jump_c()
			draw_circle(jc, 62, Color(1, 1, 1, 0.16))
			draw_arc(jc, 62, 0, TAU, 40, Color(1, 1, 1, 0.5), 4, true)
			draw_colored_polygon(PackedVector2Array([jc + Vector2(0, -28), jc + Vector2(26, 12), jc + Vector2(-26, 12)]), Color(1, 1, 1, 0.65))
			txt(jc + Vector2(0, 34), "קפיצה", 15, Color(1, 1, 1, 0.8))
			if g._can_dive():
				var dc := down_c()
				draw_circle(dc, 58, Color(1, 1, 1, 0.16))
				draw_arc(dc, 58, 0, TAU, 40, Color(1, 1, 1, 0.5), 4, true)
				draw_colored_polygon(PackedVector2Array([dc + Vector2(0, 28), dc + Vector2(26, -14), dc + Vector2(-26, -14)]), Color(1, 1, 1, 0.65))
			var sc := stick_c()
			draw_circle(sc, 100, Color(1, 1, 1, 0.12))
			draw_arc(sc, 100, 0, TAU, 40, Color(1, 1, 1, 0.45), 4, true)
			draw_circle(sc + g.stick_v * 100.0, 44, Color(1, 1, 1, 0.55))
			if g.hint_t > 0.0 and not g.menu:
				var ha := minf(g.hint_t, 1.0)
				txt(sc + Vector2(0, -128), "זזים", 26, Color(1, 1, 0.5, ha))
				txt(Vector2(size.x * 0.62, size.y * 0.42), "גוררים על המסך כדי להסתובב", 26, Color(1, 1, 0.5, ha))
				txt(ac + Vector2(-215, 0), "משתמשים במה שביד", 22, Color(1, 1, 0.5, ha))

		if g.palette_open:
			draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.35))
			var p := panel_rect()
			draw_style_box(sb_panel, p)
			txt(Vector2(p.get_center().x, p.position.y + 36), "התיק והחנות  ·  יש לכם %d מטבעות" % g.coins, 30, Color(1, 0.9, 0.4))
			for i in PALETTE.size():
				var it: int = PALETTE[i]
				var cr := cell_rect(i)
				var ir := Rect2(cr.position + Vector2(14, 4), Vector2(60, 60))
				if it == g.hotbar[g.sel]:
					draw_rect(ir.grow(5), Color(1, 0.85, 0.3))
				item(ir, it)
				if g._own(it):
					var nm: String = SHORT.get(it, NAMES[it])
					txt(Vector2(cr.get_center().x, cr.position.y + 80), nm, 17, Color.WHITE)
				else:
					var price: int = PRICES[it]
					draw_rect(ir, Color(0, 0, 0, 0.55))
					var can: bool = g.coins >= price
					draw_circle(Vector2(cr.get_center().x - 22, cr.position.y + 80), 9, Color(1.0, 0.85, 0.2))
					txt(Vector2(cr.get_center().x + 10, cr.position.y + 80), str(price), 19, Color(1.0, 0.9, 0.4) if can else Color(1.0, 0.5, 0.5))
			btn(pbtn_rect(0), "בטוח? שוב!" if g.confirm_new > 0.0 else "עולם חדש", Color(0.7, 0.25, 0.25, 0.9))
			btn(pbtn_rect(1), "יום" if g.night else "לילה", Color(0.2, 0.3, 0.7, 0.9))
			btn(pbtn_rect(2), "אויבים: כן" if g.mobs_on else "אויבים: לא", Color(0.5, 0.25, 0.6, 0.9))
			btn(pbtn_rect(3), "סגירה", Color(0.15, 0.55, 0.3, 0.9))
		elif g.menu:
			draw_rect(Rect2(Vector2.ZERO, size), Color(0.03, 0.05, 0.18, 0.55))
			var m := size * 0.5
			draw_style_box(sb_panel, Rect2(m.x - 540.0, m.y - 300.0, 1080.0, 560.0))
			txt(m - Vector2(0, 230), "עולם הקוביות", 84, Color(1, 0.9, 0.4))
			var lines: Array
			if g.touch_mode:
				lines = [
					"העיגול משמאל – זזים  ·  גוררים על המסך – מסתובבים",
					"בוחרים למטה מה מחזיקים ביד: קוביה, מכוש, נשק או קסם",
					"הכפתור הגדול מימין משתמש בו: בונה, חופר או תוקף",
					"הנשק מכוון לבד אל המפלצת הקרובה  ·  החץ – קפיצה",
					"+ פותח את התיק והחנות: נשקים, רכבים וקסמים במטבעות",
					"המטרה: למצוא 5 כוכבי זהב (החץ למעלה מראה לאן) ולנצח את מלך המפלצות!",
				]
			else:
				lines = [
					"עכבר – מסתכלים  ·  WASD – הולכים  ·  רווח – קופצים",
					"בוחרים מה מחזיקים ביד (1 עד 9 או גלגלת), וקליק שמאלי משתמש בו:",
					"קוביה – בונים  ·  מכוש – חופרים  ·  נשק – תוקפים  ·  קסם – בניין שלם",
					"רווח פעמיים מהר – יורה ומכוון לבד  ·  קליק ימני – שוברים  ·  החנות – E",
					"תעופה – F  ·  ביטול – Z  ·  רכב – R  ·  מבט מבפנים או מאחור – V",
					"המטרה: למצוא 5 כוכבי זהב (החץ למעלה מראה לאן) ולנצח את מלך המפלצות!",
					"מטבעות ממפלצות וממשימות קונים נשקים, רכבים וקסמים ב-E",
				]
			for i in lines.size():
				txt(m + Vector2(0, -140 + i * 42), lines[i], 23, Color(1, 0.9, 0.4) if str(lines[i]).begins_with("המטרה") else Color.WHITE)
			txt(m + Vector2(0, 200), "נוגעים כדי להתחיל!" if g.touch_mode else "לוחצים כדי לשחק!", 44, Color(0.5, 1, 0.6))


var state := State.LOADING
var load_step := 0
var load_progress := 0.0
var loaded_save := false

var blocks := PackedByteArray()
var colmax := PackedInt32Array()
var solid := PackedByteArray()
var opaque := PackedByteArray()
var side1: Array[Vector3i] = []
var side2: Array[Vector3i] = []
var side3: Array[Vector3i] = []
var chunks: Array[MeshInstance3D] = []
var dirty := {}
var atlas: ImageTexture
var block_mat: ShaderMaterial
var water_mat: ShaderMaterial
var sun: MeshInstance3D
var sun_mat: StandardMaterial3D
var halo_mat: StandardMaterial3D
var blot := PackedFloat32Array()
var sky_mat: ProceduralSkyMaterial
var scene_env: Environment
var clouds: Array[Node3D] = []
var cloud_mat: StandardMaterial3D
var sea_mats: Array[StandardMaterial3D] = []

var cam: Camera3D
var hand: Node3D
var body: Node3D
var body_head: Node3D
var body_hand: Node3D
var body_legs: Array[Node3D] = []
var body_arms: Array[Node3D] = []
var walk_t := 0.0
var third := true
var cam_back := 0.0
var vehicles: Array[Veh] = []
var riding: Veh = null
var near_veh: Veh = null
var hand_item := -1
var hand_kick := 0.0
var outline: MeshInstance3D
var pos := Vector3.ZERO
var vel := Vector3.ZERO
var spawn := Vector3.ZERO
var yaw := 0.0
var pitch := -0.2
var on_ground := false
var flying := false
var under_water := false
var shake := 0.0
var last_space := -10.0
var space_fire := false

const START_BAR := [W_PICK, W_SWORD, GRASS, PLANKS, BRICK, STONE, GLASS, LOG, SAND]
var hotbar: Array[int] = [W_PICK, W_SWORD, GRASS, PLANKS, BRICK, STONE, GLASS, LOG, SAND]
var sel := 2
var world_no := 1
var coins := 0
var owned := {}
var stats := {}
var mission := 0
var star_pos: Array = []
var star_got: Array = []
var star_guard: Array = []
var star_nodes: Array = []
var coin_pos: Array = []
var coin_nodes: Array = []
var portal_pos := Vector3.INF
var vaults: Array = []
var speed_t := 0.0
var hook_t := 0.0
var flying_hint := false
var hook_to := Vector3.ZERO
var hook_line: MeshInstance3D
var paint_i := 0
var goblin_t := 40.0
var power_t := 0.0
var gliding := false
var chute: Node3D
var drops: Array = []
var rockets: Array = []
var pet: Node3D
var pet_legs: Array[Node3D] = []
var pet_pos := Vector3.ZERO
var pet_vy := 0.0
var pet_bite := 0.0
var pet_walk := 0.0
var vault_nodes: Array = []
var portal_node: Node3D
var king_t := 4.0
var fireworks := 0.0
var last_sel := 4
var palette_open := false
var menu := true
var night := false
var confirm_new := 0.0
var toast := ""
var toast_t := 0.0
var big := ""
var big_t := 0.0
var save_t := 0.0

var touch_mode := false
var last_touch_ms := -10000
var lock_ms := -10000
var wheel_ms := -10000
var stick_id := NO_TOUCH
var stick_o := Vector2.ZERO
var stick_v := Vector2.ZERO
var look_id := NO_TOUCH
var jump_touch := NO_TOUCH
var act_touch := NO_TOUCH
var hint_t := 30.0
var down_touch := NO_TOUCH
var taps := {}
var hold_t := 0.0
var cool := 0.0

var rec := PackedInt32Array()
var undo_stack: Array[PackedInt32Array] = []
var stamp_q: Array = []
var fuses: Array[Fuse] = []
var bits: Array[Bit] = []
var bit_mats := {}
var bit_mesh: BoxMesh

var mobs_on := true
var mobs: Array[Mob] = []
var shots: Array[Shot] = []
var beams: Array = []
var seen_kinds := {}
var hp := MAX_HP
var max_hp := MAX_HP
var level := 1
var xp := 0
var day_t := 0.0
var dusk := 0.0
var invuln := 0.0
var hurt_flash := 0.0
var regen := 0.0
var wave := 0
var wave_t := 10.0
var kills := 0

var bidi := true
var hud: Hud
var sfx := {}
var rng := RandomNumberGenerator.new()


func _ready() -> void:
	rng.randomize()
	bidi = TextServerManager.get_primary_interface().has_feature(TextServer.FEATURE_BIDI_LAYOUT)
	touch_mode = DisplayServer.is_touchscreen_available()
	solid.resize(256)
	opaque.resize(256)
	for id in range(1, 37):
		solid[id] = 0 if id == WATER else 1
		opaque[id] = 0 if id == WATER or id == GLASS else 1
	for f in 6:
		var n: Vector3i = DIRS[f]
		var axes: Array[int] = []
		for a in 3:
			if n[a] == 0:
				axes.append(a)
		for c in 4:
			var co: Vector3i = CORN[f * 4 + c]
			var a1 := Vector3i.ZERO
			var a2 := Vector3i.ZERO
			a1[axes[0]] = co[axes[0]] * 2 - 1
			a2[axes[1]] = co[axes[1]] * 2 - 1
			side1.append(n + a1)
			side2.append(n + a2)
			side3.append(n + a1 + a2)
	_build_atlas()
	_build_scene()
	_build_sounds()
	hud = Hud.new()
	hud.g = self
	hud.font = load("res://font.ttf")
	hud.set_anchors_preset(Control.PRESET_FULL_RECT)
	hud.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	var layer := CanvasLayer.new()
	add_child(layer)
	layer.add_child(hud)


# ---------------------------------------------------------------- textures ----

func _vary(c: Color, a: float) -> Color:
	return Color(clampf(c.r * (1.0 + a), 0, 1), clampf(c.g * (1.0 + a), 0, 1), clampf(c.b * (1.0 + a), 0, 1))


func _build_atlas() -> void:
	var img := Image.create(256, 256, false, Image.FORMAT_RGBA8)
	var r := RandomNumberGenerator.new()
	r.seed = 7
	for id in range(1, 37):
		for face in 3:
			var tile := id * 3 + face
			var ox := (tile % 16) * 16
			var oy := (tile / 16) * 16
			# A 4 by 4 grid of random shades, the same on opposite edges so that tiles join smoothly.
			blot.resize(25)
			for k in 25:
				blot[k] = r.randf_range(-1.0, 1.0)
			for k in 5:
				blot[k * 5 + 4] = blot[k * 5]
				blot[20 + k] = blot[k]
			for py in 16:
				for px in 16:
					img.set_pixel(ox + px, oy + py, _pixel(id, face, px, py, r))
	atlas = ImageTexture.create_from_image(img)


func _pixel(id: int, face: int, px: int, py: int, r: RandomNumberGenerator) -> Color:
	var base: Color = COLORS[id]
	var gx := px / 4.0
	var gy := py / 4.0
	var x0 := mini(int(gx), 3)
	var y0 := mini(int(gy), 3)
	var n := lerpf(lerpf(blot[y0 * 5 + x0], blot[y0 * 5 + x0 + 1], gx - x0), lerpf(blot[y0 * 5 + 5 + x0], blot[y0 * 5 + 6 + x0], gx - x0), gy - y0)
	n = n * 0.8 + r.randf_range(-1.0, 1.0) * 0.3
	var edge := px == 0 or py == 0 or px == 15 or py == 15
	var d := maxf(absf(px - 7.5), absf(py - 7.5))
	match id:
		GRASS:
			if face == 0 or (face == 1 and py < 3 + (px * 13 + 5) % 3):
				return _vary(base, n * 0.1)
			return _vary(COLORS[DIRT], n * 0.12)
		DIRT, BEDROCK:
			return _vary(base, n * 0.14)
		STONE:
			return _vary(base, n * 0.07 - (0.18 if r.randf() < 0.07 else 0.0))
		SAND:
			return _vary(base, n * 0.06)
		SNOW:
			return _vary(base, n * 0.03)
		WATER:
			return _vary(base, n * 0.04)
		LEAVES:
			return _vary(base, n * 0.18 - (0.35 if r.randf() < 0.12 else 0.0))
		LOG:
			if face == 1:
				return _vary(base, n * 0.05 - (0.2 if (px * 5) % 7 < 2 else 0.0))
			if d > 6.0:
				return _vary(base, n * 0.05)
			return _vary(COLORS[PLANKS], -0.15 if int(d) % 2 == 0 else 0.05)
		PLANKS:
			if py % 4 == 3 or px == ((py / 4) * 5 + 3) % 16:
				return _vary(base, -0.28)
			return _vary(base, n * 0.05)
		BRICK:
			if py % 4 == 3 or (px + ((py / 4) % 2) * 4) % 8 == 7:
				return Color(0.82, 0.8, 0.74)
			return _vary(base, n * 0.1)
		SBRICK:
			if py % 8 == 7 or (px + ((py / 8) % 2) * 8) % 16 == 15:
				return _vary(base, -0.35)
			return _vary(base, n * 0.06)
		GLASS:
			if edge:
				return Color(0.88, 0.96, 1.0)
			if (px + py == 9 or px + py == 10) and px >= 3 and px <= 7:
				return Color(1, 1, 1)
			return Color(0.7, 0.9, 1.0, 0.0)
		LAMP:
			if d > 6.0:
				return Color(0.95, 0.6, 0.15)
			return Color(1.0, 0.95, 0.6).lerp(Color.WHITE, 1.0 - d / 6.0)
		BOOM:
			if face == 1:
				if py >= 5 and py <= 11:
					if (px == 7 or px == 8) and (py == 10 or (py >= 6 and py <= 8)):
						return Color(1.0, 0.85, 0.2)
					return Color(0.14, 0.12, 0.13)
				return _vary(base, n * 0.06)
			if face == 0 and d < 2.0:
				return Color(1.0, 0.85, 0.2) if d < 1.0 else Color(0.14, 0.12, 0.13)
			return _vary(base, n * 0.06)
		TRAMP:
			if face == 0:
				var e := Vector2(px - 7.5, py - 7.5).length()
				if edge:
					return Color(0.15, 0.15, 0.2)
				return Color.WHITE if e > 4.2 and e < 6.0 else _vary(base, n * 0.04)
			if face == 1:
				if py < 3:
					return base
				return Color(1.0, 0.85, 0.2) if (px + py) % 4 == 0 else Color(0.2, 0.2, 0.26)
			return Color(0.2, 0.2, 0.26)
		RAINBOW:
			var k := (py if face == 1 else px) * 6 / 16
			return COLORS[RAINBOW_IDS[k]]
		ORE_GOLD, ORE_GEM:
			var spot := Vector2(px % 8 - 3.5, py % 8 - 3.5).length() < 1.7 and (px / 8 + py / 8) % 2 == 0
			if spot or r.randf() < 0.04:
				return base.lerp(Color.WHITE, 0.25 if (px + py) % 2 == 0 else 0.0)
			return _vary(COLORS[STONE], n * 0.07)
		ANCIENT:
			if py % 8 == 7 or (px + ((py / 8) % 2) * 8) % 16 == 15:
				return _vary(base, -0.45)
			if (px % 8 == 3 and py % 8 >= 2 and py % 8 <= 4) or (py % 8 == 3 and px % 8 >= 2 and px % 8 <= 5):
				return Color(0.45, 0.8, 0.75)
			return _vary(base, n * 0.08)
		CHEST:
			if face == 1 and px >= 6 and px <= 9 and py >= 5 and py <= 9:
				return Color(0.2, 0.15, 0.1) if px >= 7 and px <= 8 and py >= 6 and py <= 8 else Color(1.0, 0.85, 0.2)
			if px == 0 or px == 15 or py == 0 or py == 15 or py == 5 or px == 3 or px == 12:
				return Color(1.0, 0.8, 0.2) if (px == 3 or px == 12 or py == 5) and not (px == 0 or px == 15 or py == 0 or py == 15) else _vary(base, -0.45)
			return _vary(base, n * 0.06 - (0.15 if py % 4 == 3 else 0.0))
		CANNON:
			if face == 0:
				var ring := Vector2(px - 7.5, py - 7.5).length()
				if ring < 3.0:
					return Color(0.05, 0.05, 0.08)
				return Color(0.95, 0.3, 0.2) if ring < 5.0 else _vary(base, n * 0.08)
			if face == 1 and py >= 6 and py <= 8:
				return Color(0.95, 0.3, 0.2)
			return _vary(base, n * 0.08 - (0.2 if edge else 0.0))
		FIREWORK:
			if face == 0:
				return Color(1.0, 0.85, 0.2) if d < 3.0 else _vary(base, n * 0.05)
			if face == 1:
				return Color.WHITE if (px + py) % 8 < 3 else (Color(0.2, 0.45, 0.95) if (px + py) % 8 == 5 else _vary(base, n * 0.05))
			return _vary(base, -0.3)
		MAGMA:
			if r.randf() < 0.3:
				return Color(1.0, 0.75, 0.2)
			return _vary(Color(0.75, 0.2, 0.05), n * 0.25)
		CACTUS:
			if face == 1:
				if px % 4 == 1 and py % 3 == 0:
					return Color(0.95, 0.95, 0.8)
				return _vary(base, n * 0.06 - (0.2 if px % 4 == 3 else 0.0))
			return _vary(base, n * 0.08)
		GOLD, GEM:
			if r.randf() < 0.09:
				return base.lerp(Color.WHITE, 0.7)
			return _vary(base, n * 0.05 - (0.15 if edge else 0.0))
	return _vary(base, n * 0.05 - (0.14 if edge else 0.0))


# ------------------------------------------------------------------- scene ----

func _unshaded(c: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	if c.a < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	return m


func _build_scene() -> void:
	var sh := Shader.new()
	sh.code = BLOCK_SHADER
	block_mat = ShaderMaterial.new()
	block_mat.shader = sh
	block_mat.set_shader_parameter("atlas", atlas)
	var wsh := Shader.new()
	wsh.code = WATER_SHADER
	water_mat = ShaderMaterial.new()
	water_mat.shader = wsh
	# A sun (a moon at night) that stays far away in one corner of the sky.
	sun = MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 20.0
	sm.height = 40.0
	sm.radial_segments = 16
	sm.rings = 8
	sun.mesh = sm
	sun_mat = _unshaded(Color(1.0, 0.95, 0.7))
	sun_mat.disable_fog = true
	sun.material_override = sun_mat
	add_child(sun)
	var halo := MeshInstance3D.new()
	var hm := SphereMesh.new()
	hm.radius = 34.0
	hm.height = 68.0
	hm.radial_segments = 16
	hm.rings = 8
	halo.mesh = hm
	halo_mat = _unshaded(Color(1.0, 0.95, 0.7, 0.22))
	halo_mat.disable_fog = true
	halo.material_override = halo_mat
	sun.add_child(halo)

	for i in NCX * NCZ:
		var mi := MeshInstance3D.new()
		mi.visibility_range_end = 130.0
		add_child(mi)
		chunks.append(mi)

	sky_mat = ProceduralSkyMaterial.new()
	var sky := Sky.new()
	sky.sky_material = sky_mat
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.sky = sky
	env.fog_enabled = true
	env.fog_density = 0.0035
	env.fog_sky_affect = 0.0
	scene_env = env
	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)

	cam = Camera3D.new()
	cam.fov = 75.0
	cam.near = 0.05
	cam.far = 600.0
	add_child(cam)
	hand = Node3D.new()
	cam.add_child(hand)
	_build_body()

	# The open sea around the island, and its floor.
	var sea_y := SEA + 0.88
	var far := 900.0
	var parts := [
		[Vector3(-far * 0.5, sea_y, SZ * 0.5), Vector2(far, SZ + far * 2)],
		[Vector3(SX + far * 0.5, sea_y, SZ * 0.5), Vector2(far, SZ + far * 2)],
		[Vector3(SX * 0.5, sea_y, -far * 0.5), Vector2(SX, far)],
		[Vector3(SX * 0.5, sea_y, SZ + far * 0.5), Vector2(SX, far)],
	]
	for part: Array in parts:
		var pm := PlaneMesh.new()
		pm.size = part[1]
		var mi := MeshInstance3D.new()
		mi.mesh = pm
		mi.material_override = water_mat
		mi.position = part[0]
		add_child(mi)
	var floor_mesh := PlaneMesh.new()
	floor_mesh.size = Vector2(far * 2, far * 2)
	var fl := MeshInstance3D.new()
	fl.mesh = floor_mesh
	var floor_mat := _unshaded(Color(0.1, 0.25, 0.55))
	sea_mats.append(floor_mat)
	fl.material_override = floor_mat
	fl.position = Vector3(SX * 0.5, 0.9, SZ * 0.5)
	add_child(fl)

	cloud_mat = _unshaded(Color(1, 1, 1, 0.9))
	for i in 14:
		var bm := BoxMesh.new()
		bm.size = Vector3(rng.randf_range(10, 22), 2.5, rng.randf_range(7, 13))
		var c := MeshInstance3D.new()
		c.mesh = bm
		c.material_override = cloud_mat
		c.position = Vector3(rng.randf_range(-120, 220), rng.randf_range(72, 84), rng.randf_range(-120, 220))
		add_child(c)
		clouds.append(c)

	# A thin frame around the block the crosshair points at.
	var e := 1.004
	var s := -0.004
	var pts := PackedVector3Array()
	var cs := [Vector3(s, s, s), Vector3(e, s, s), Vector3(e, s, e), Vector3(s, s, e), Vector3(s, e, s), Vector3(e, e, s), Vector3(e, e, e), Vector3(s, e, e)]
	for pair: Array in [[0, 1], [1, 2], [2, 3], [3, 0], [4, 5], [5, 6], [6, 7], [7, 4], [0, 4], [1, 5], [2, 6], [3, 7]]:
		pts.append(cs[pair[0]])
		pts.append(cs[pair[1]])
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = pts
	var om := ArrayMesh.new()
	om.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, arr)
	outline = MeshInstance3D.new()
	outline.mesh = om
	outline.material_override = _unshaded(Color(0.05, 0.05, 0.1))
	outline.visible = false
	add_child(outline)

	bit_mesh = BoxMesh.new()
	bit_mesh.size = Vector3.ONE * 0.2
	_apply_time()


func _apply_time() -> void:
	# dusk runs from 0 (day) to 1 (night), so that evening and morning fade in.
	var theme := (world_no - 1) % 4
	var tint := Color.WHITE.lerp(Color(0.34, 0.4, 0.62), dusk)
	block_mat.set_shader_parameter("tint", Vector3(tint.r, tint.g, tint.b))
	water_mat.set_shader_parameter("tint", Vector3(tint.r, tint.g, tint.b))
	var day_glow := Color(1.0, 0.6, 0.3) if theme == 3 else Color(1.0, 0.95, 0.7)
	var glow := day_glow.lerp(Color(0.85, 0.9, 1.0), dusk)
	sun_mat.albedo_color = glow
	halo_mat.albedo_color = Color(glow.r, glow.g, glow.b, 0.22)
	sun.scale = Vector3.ONE * lerpf(1.0, 0.7, dusk)
	cloud_mat.albedo_color = Color(tint.r, tint.g, tint.b, 0.9)
	sea_mats[0].albedo_color = Color(0.1 * tint.r, 0.25 * tint.g, 0.55 * tint.b)
	var top: Color = [Color(0.22, 0.5, 0.95), Color(0.25, 0.55, 0.95), Color(0.45, 0.65, 0.95), Color(0.3, 0.12, 0.14)][theme]
	var low: Color = [Color(0.68, 0.85, 1.0), Color(1.0, 0.88, 0.65), Color(0.9, 0.95, 1.0), Color(0.95, 0.5, 0.25)][theme]
	sky_mat.sky_top_color = top.lerp(Color(0.01, 0.02, 0.08), dusk)
	sky_mat.sky_horizon_color = low.lerp(Color(0.08, 0.1, 0.25), dusk)
	scene_env.fog_light_color = sky_mat.sky_horizon_color
	sky_mat.ground_bottom_color = sky_mat.sky_horizon_color
	sky_mat.ground_horizon_color = sky_mat.sky_horizon_color


## The day turns by itself: about three minutes of light, then under two of night,
## when monsters are tougher and pay double.
func _update_day(dt: float) -> void:
	day_t = fmod(day_t + dt / DAY_LEN, 1.0)
	var now_night := day_t >= 0.65
	if now_night != night:
		night = now_night
		if night:
			_announce("הלילה יורד!")
			toast = "בלילה המפלצות חזקות יותר, והמטבעות מהן כפולים"
		else:
			_announce("בוקר טוב!")
			toast = "השמש זרחה. המפלצות חוזרות לכוח רגיל"
		toast_t = 5.0
	var want := 1.0 if night else 0.0
	if dusk != want:
		dusk = move_toward(dusk, want, dt / 4.0)
		_apply_time()


## Experience: every few of these is a level, and a level is one more heart and harder hits.
func _earn(n: int) -> void:
	xp += n
	while xp >= level * 6:
		xp -= level * 6
		level += 1
		max_hp = mini(MAX_HP + level - 1, 16)
		hp = max_hp
		fireworks = 2.0
		_announce("עליתם לרמה %d!" % level)
		toast = "עוד לב אחד, ומכות חזקות יותר" if level <= 7 else "מכות חזקות יותר"
		toast_t = 5.0
		_play("win")
		save_t = 1.0


# ------------------------------------------------------------------- world ----

func _blk(x: int, y: int, z: int) -> int:
	if y < 0:
		return BEDROCK
	if y >= SY:
		return AIR
	if x < 0 or z < 0 or x >= SX or z >= SZ:
		return WATER if y <= SEA else AIR
	return blocks[(y * SZ + z) * SX + x]


func _inside(x: int, y: int, z: int) -> bool:
	return x >= 0 and z >= 0 and x < SX and z < SZ and y >= 1 and y < SY


## Changes one block, remembers what was there (for undo) and marks the meshes to rebuild.
func _setb(x: int, y: int, z: int, id: int, record: bool = true) -> void:
	if not _inside(x, y, z):
		return
	var i := (y * SZ + z) * SX + x
	if blocks[i] == id:
		return
	if record:
		rec.append(i)
		rec.append(blocks[i])
	blocks[i] = id
	if id != AIR and y > colmax[z * SX + x]:
		colmax[z * SX + x] = y
	for dz in [-1, 0, 1]:
		for dx in [-1, 0, 1]:
			var ax: int = x + dx
			var az: int = z + dz
			if ax >= 0 and az >= 0 and ax < SX and az < SZ:
				dirty[(az / CH) * NCX + ax / CH] = true
	save_t = 4.0


func _commit() -> void:
	if rec.is_empty() or not stamp_q.is_empty():
		return
	undo_stack.append(rec)
	rec = PackedInt32Array()
	if undo_stack.size() > 60:
		undo_stack.pop_front()


func _undo() -> void:
	stamp_q.clear()
	_commit()
	if undo_stack.is_empty():
		_say("אין מה לבטל")
		return
	var a: PackedInt32Array = undo_stack.pop_back()
	var k := a.size() - 2
	while k >= 0:
		var i := a[k]
		_setb(i % SX, i / (SX * SZ), (i / SX) % SZ, a[k + 1], false)
		k -= 2
	_play("undo")
	_say("בוטל")


func _generate() -> void:
	blocks = PackedByteArray()
	blocks.resize(SX * SZ * SY)
	var noise := FastNoiseLite.new()
	noise.seed = rng.randi()
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	noise.frequency = 0.011
	noise.fractal_octaves = 3
	var hs := PackedInt32Array()
	hs.resize(SX * SZ)
	var theme := (world_no - 1) % 4
	for z in SZ:
		for x in SX:
			var dx := (x - SX * 0.5) / (SX * 0.5)
			var dz := (z - SZ * 0.5) / (SZ * 0.5)
			var d := sqrt(dx * dx + dz * dz)
			var n := noise.get_noise_2d(x, z)
			# Mostly one flat level, with hills and lakes here and there and a wide meadow in the middle.
			var land := SEA + 3.0
			if n > 0.2:
				land += (n - 0.2) * 36.0
			elif n < -0.36:
				land += (n + 0.36) * 30.0
			var mid := smoothstep(30.0, 16.0, Vector2(x - SX / 2, z - SZ / 2).length())
			land = lerpf(land, SEA + 3.0, mid)
			var h := clampi(roundi(land - smoothstep(0.72, 1.0, d) * 20.0), 2, SY - 16)
			hs[z * SX + x] = h
			var beach := h <= SEA + 1
			for y in h + 1:
				var id := STONE
				if y == 0:
					id = BEDROCK
				elif y == h:
					id = SAND if beach else (SNOW if h >= SEA + 10 else GRASS)
					if theme == 1:
						id = SAND
					elif theme == 2:
						id = SNOW
					elif theme == 3:
						id = STONE if beach else (MAGMA if noise.get_noise_2d(x * 4.0 + 500.0, z * 4.0) > 0.42 else (BLACK if h >= SEA + 5 else STONE))
				elif y > h - 4:
					id = SAND if beach or theme == 1 else (STONE if theme == 3 else DIRT)
				blocks[(y * SZ + z) * SX + x] = id
			for y in range(h + 1, SEA + 1):
				blocks[(y * SZ + z) * SX + x] = ICE if theme == 2 and y == SEA else WATER
	for i in 320:
		var x := rng.randi_range(4, SX - 5)
		var z := rng.randi_range(4, SZ - 5)
		var h := hs[z * SX + x]
		var ground := blocks[(h * SZ + z) * SX + x]
		if h <= SEA + 1 or ground == MAGMA or Vector2(x - SX / 2, z - SZ / 2).length() < 10.0:
			continue
		if theme == 1:
			# Cactus, and now and then a small sandstone pyramid.
			if rng.randf() < 0.08:
				for y in 4:
					for lz in range(-3 + y, 4 - y):
						for lx in range(-3 + y, 4 - y):
							blocks[((h + 1 + y) * SZ + z + lz) * SX + x + lx] = GOLD if y == 3 else SAND
			else:
				for y in range(h + 1, h + 1 + rng.randi_range(2, 4)):
					blocks[(y * SZ + z) * SX + x] = CACTUS
			continue
		if theme == 3:
			# Burnt trunks and black spikes.
			var spike := rng.randf() < 0.5
			for y in range(h + 1, h + 1 + rng.randi_range(2, 6)):
				blocks[(y * SZ + z) * SX + x] = BLACK if spike else LOG
			continue
		var th := rng.randi_range(4, 6)
		for y in range(h + 1, h + 1 + th):
			blocks[(y * SZ + z) * SX + x] = LOG
		for dy in range(-2, 2):
			var rad := 2 if dy < 0 else 1
			for lz in range(-rad, rad + 1):
				for lx in range(-rad, rad + 1):
					if absi(lx) == rad and absi(lz) == rad and rng.randf() < 0.6:
						continue
					var li := ((h + th + dy) * SZ + z + lz) * SX + x + lx
					if blocks[li] == AIR:
						blocks[li] = SNOW if theme == 2 and dy == 1 else LEAVES
	_place_underground(hs)
	_scan_colmax()
	_place_goals()
	# Start on dry land, as near the middle as possible.
	var best := Vector2i(SX / 2, SZ / 2)
	var found := false
	for rad in 30:
		for z in range(SZ / 2 - rad, SZ / 2 + rad + 1):
			for x in range(SX / 2 - rad, SX / 2 + rad + 1):
				if not found and hs[z * SX + x] > SEA and blocks[((hs[z * SX + x] + 1) * SZ + z) * SX + x] == AIR:
					best = Vector2i(x, z)
					found = true
		if found:
			break
	spawn = Vector3(best.x + 0.5, hs[best.y * SX + best.x] + 1.0, best.y + 0.5)


func _scan_colmax() -> void:
	colmax.resize(SX * SZ)
	for z in SZ:
		for x in SX:
			var y := SY - 1
			while y > 0 and blocks[(y * SZ + z) * SX + x] == AIR:
				y -= 1
			colmax[z * SX + x] = y


func _mesh_chunk(ci: int) -> void:
	var cx := ci % NCX
	var cz := ci / NCX
	var v := PackedVector3Array()
	var uv := PackedVector2Array()
	var col := PackedColorArray()
	var idx := PackedInt32Array()
	var wv := PackedVector3Array()
	var widx := PackedInt32Array()
	var aos := [0, 0, 0, 0]
	for z in range(cz * CH, cz * CH + CH):
		for x in range(cx * CH, cx * CH + CH):
			var top := colmax[z * SX + x]
			var inner := x > 0 and z > 0 and x < SX - 1 and z < SZ - 1
			for y in top + 1:
				var bi := (y * SZ + z) * SX + x
				var id := blocks[bi]
				if id == AIR:
					continue
				# Buried on every side: nothing to draw. Read straight from the array, as most blocks end here.
				if inner and y > 0 and y < SY - 1 and opaque[blocks[bi + 1]] == 1 and opaque[blocks[bi - 1]] == 1 \
						and opaque[blocks[bi + SX]] == 1 and opaque[blocks[bi - SX]] == 1 \
						and opaque[blocks[bi + SX * SZ]] == 1 and opaque[blocks[bi - SX * SZ]] == 1:
					continue
				for f in 6:
					var dv: Vector3i = DIRS[f]
					var nid := _blk(x + dv.x, y + dv.y, z + dv.z)
					if opaque[nid] == 1 or (nid == id and (id == WATER or id == GLASS)):
						continue
					if id == WATER:
						var wb := wv.size()
						var lower := 0.12 if _blk(x, y + 1, z) != WATER else 0.0
						for c in 4:
							var wc: Vector3i = CORN[f * 4 + c]
							wv.append(Vector3(x + wc.x, y + wc.y - (lower if wc.y == 1 else 0.0), z + wc.z))
						widx.append_array([wb, wb + 1, wb + 2, wb, wb + 2, wb + 3])
						continue
					var b := v.size()
					var tile := id * 3 + int(FACE_TILE[f])
					var tu := float(tile % 16) * T
					var tv := float(tile / 16) * T
					var shade: float = SHADE[f]
					var glow := 1.0 if id == LAMP or id == MAGMA else 0.0
					for c in 4:
						var k := f * 4 + c
						var co: Vector3i = CORN[k]
						v.append(Vector3(x + co.x, y + co.y, z + co.z))
						uv.append(Vector2(tu + UVX[c] * T, tv + UVY[c] * T))
						var o1: Vector3i = side1[k]
						var o2: Vector3i = side2[k]
						var o3: Vector3i = side3[k]
						var s1 := opaque[_blk(x + o1.x, y + o1.y, z + o1.z)]
						var s2 := opaque[_blk(x + o2.x, y + o2.y, z + o2.z)]
						var ao := 0
						if s1 == 0 or s2 == 0:
							ao = 3 - s1 - s2 - opaque[_blk(x + o3.x, y + o3.y, z + o3.z)]
						aos[c] = ao
						var l: float = 1.0 if glow > 0.0 else shade * float(AOL[ao])
						col.append(Color(l, l, l, glow))
					if aos[0] + aos[2] < aos[1] + aos[3]:
						idx.append_array([b + 1, b + 2, b + 3, b + 1, b + 3, b])
					else:
						idx.append_array([b, b + 1, b + 2, b, b + 2, b + 3])
	var mesh := ArrayMesh.new()
	if not v.is_empty():
		var arr := []
		arr.resize(Mesh.ARRAY_MAX)
		arr[Mesh.ARRAY_VERTEX] = v
		arr[Mesh.ARRAY_TEX_UV] = uv
		arr[Mesh.ARRAY_COLOR] = col
		arr[Mesh.ARRAY_INDEX] = idx
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
		mesh.surface_set_material(mesh.get_surface_count() - 1, block_mat)
	if not wv.is_empty():
		var arr2 := []
		arr2.resize(Mesh.ARRAY_MAX)
		arr2[Mesh.ARRAY_VERTEX] = wv
		arr2[Mesh.ARRAY_INDEX] = widx
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr2)
		mesh.surface_set_material(mesh.get_surface_count() - 1, water_mat)
	chunks[ci].mesh = mesh


func _raycast(o: Vector3, d: Vector3, maxd: float) -> Array:
	var x := floori(o.x)
	var y := floori(o.y)
	var z := floori(o.z)
	var sx := 1 if d.x > 0 else -1
	var sy := 1 if d.y > 0 else -1
	var sz := 1 if d.z > 0 else -1
	var tdx := absf(1.0 / d.x) if d.x != 0.0 else INF
	var tdy := absf(1.0 / d.y) if d.y != 0.0 else INF
	var tdz := absf(1.0 / d.z) if d.z != 0.0 else INF
	var tmx := (x + (1 if sx > 0 else 0) - o.x) / d.x if d.x != 0.0 else INF
	var tmy := (y + (1 if sy > 0 else 0) - o.y) / d.y if d.y != 0.0 else INF
	var tmz := (z + (1 if sz > 0 else 0) - o.z) / d.z if d.z != 0.0 else INF
	var prev := Vector3i(x, y, z)
	var t := 0.0
	while t <= maxd:
		if _inside(x, y, z) or y == 0:
			if solid[_blk(x, y, z)] == 1:
				return [Vector3i(x, y, z), prev]
		prev = Vector3i(x, y, z)
		if tmx < tmy and tmx < tmz:
			x += sx
			t = tmx
			tmx += tdx
		elif tmy < tmz:
			y += sy
			t = tmy
			tmy += tdy
		else:
			z += sz
			t = tmz
			tmz += tdz
	return []


## Is a box standing at p (the middle of its bottom) inside something solid?
func _blocked(p: Vector3, w: float, h: float) -> bool:
	var x0 := floori(p.x - w)
	var x1 := floori(p.x + w)
	var z0 := floori(p.z - w)
	var z1 := floori(p.z + w)
	var y0 := floori(p.y)
	var y1 := mini(floori(p.y + h), SY - 1)
	if x0 < 0 or z0 < 0 or x1 >= SX or z1 >= SZ or y0 < 0:
		return true
	for y in range(y0, y1 + 1):
		for z in range(z0, z1 + 1):
			for x in range(x0, x1 + 1):
				if solid[blocks[(y * SZ + z) * SX + x]] == 1:
					return true
	return false


# ------------------------------------------------------------------ player ----

func _move_input() -> Vector2:
	var m := stick_v * Vector2(1, -1)
	if Input.is_physical_key_pressed(KEY_W) or Input.is_physical_key_pressed(KEY_UP):
		m.y += 1.0
	if Input.is_physical_key_pressed(KEY_S) or Input.is_physical_key_pressed(KEY_DOWN):
		m.y -= 1.0
	if Input.is_physical_key_pressed(KEY_D) or Input.is_physical_key_pressed(KEY_RIGHT):
		m.x += 1.0
	if Input.is_physical_key_pressed(KEY_A) or Input.is_physical_key_pressed(KEY_LEFT):
		m.x -= 1.0
	return m.limit_length(1.0)


func _respawn() -> void:
	riding = null
	pos = spawn
	vel = Vector3.ZERO
	while _blocked(pos, PW, PH) and pos.y < SY + 2:
		pos.y += 1.0


func _update_player(dt: float, active: bool) -> void:
	_update_vehicles(dt, active)
	if riding != null:
		_update_hand(dt)
		return
	while _blocked(pos, PW, PH) and pos.y < SY + 2:
		pos.y += 1.0
	var inp := _move_input() if active else Vector2.ZERO
	var jump := active and (Input.is_physical_key_pressed(KEY_SPACE) or jump_touch != NO_TOUCH)
	var down := active and (Input.is_physical_key_pressed(KEY_SHIFT) or down_touch != NO_TOUCH)
	var fwd := Vector3(-sin(yaw), 0, -cos(yaw))
	var right := Vector3(cos(yaw), 0, -sin(yaw))
	var wish := fwd * inp.y + right * inp.x
	var in_water := _blk(floori(pos.x), floori(pos.y + 0.9), floori(pos.z)) == WATER
	var sp := FLY if flying else (WALK * 0.65 if in_water else WALK)
	if speed_t > 0.0:
		sp *= 1.7
	var k := minf(1.0, dt * (12.0 if on_ground or flying else 5.0))
	if gliding:
		# Shot from a cannon: the flight keeps its speed and steers only a little.
		k = minf(1.0, dt * 0.5)
		if in_water or flying:
			gliding = false
	vel.x = lerpf(vel.x, wish.x * sp, k)
	vel.z = lerpf(vel.z, wish.z * sp, k)
	if flying:
		vel.y = lerpf(vel.y, ((1.0 if jump else 0.0) - (1.0 if down else 0.0)) * 8.0, minf(1.0, dt * 10.0))
	elif in_water:
		vel.y = maxf(vel.y - GRAVITY * 0.25 * dt, -2.5)
		if jump:
			vel.y = 3.6
	else:
		vel.y = maxf(vel.y - GRAVITY * dt, -5.0 if gliding else -45.0)
		if jump and on_ground:
			vel.y = JUMP * (1.3 if speed_t > 0.0 else 1.0)
			_play("jump")

	if hook_t > 0.0:
		# Reeled in along the rope.
		hook_t -= dt
		gliding = false
		var pull := hook_to - (pos + Vector3(0, 0.9, 0))
		if pull.length() < 1.3:
			hook_t = 0.0
			vel = Vector3(0, 5.0, 0)
		else:
			vel = pull.normalized() * 24.0
	var p := pos
	var hit_wall := false
	p.x += vel.x * dt
	if _blocked(p, PW, PH):
		p.x = pos.x
		vel.x = 0.0
		hit_wall = true
	p.z += vel.z * dt
	if _blocked(p, PW, PH):
		p.z = pos.z
		vel.z = 0.0
		hit_wall = true
	var oy := p.y
	p.y += vel.y * dt
	on_ground = false
	if _blocked(p, PW, PH):
		p.y = oy
		if vel.y < 0.0:
			var sn := floorf(oy + 0.001)
			if sn < oy and not _blocked(Vector3(p.x, sn, p.z), PW, PH):
				p.y = sn
			on_ground = true
			vel.y = 0.0
			gliding = false
			if _blk(floori(p.x), floori(p.y - 0.5), floori(p.z)) == CANNON and not flying:
				vel = fwd * 26.0 + Vector3(0, 27.0, 0)
				on_ground = false
				gliding = true
				shake = 0.8
				_burst(p + Vector3(0, 0.3, 0), Color(1.0, 0.7, 0.2), 20)
				_play("boom")
				_say("יוהו! המצנח נפתח בירידה")
			if _blk(floori(p.x), floori(p.y - 0.5), floori(p.z)) == MAGMA:
				_hurt_player(1, Vector3.ZERO)
			if _blk(floori(p.x), floori(p.y - 0.5), floori(p.z)) == TRAMP and not flying:
				vel.y = 20.0 if jump else 15.0
				on_ground = false
				_play("boing")
		else:
			vel.y = 0.0
	if hook_t > 0.0 and hit_wall:
		hook_t = 0.0
	# Walking into a single step hops onto it.
	if hit_wall and on_ground and not flying and wish.length() > 0.2:
		if not _blocked(p + wish.normalized() * 0.5 + Vector3(0, 1.05, 0), PW, PH):
			vel.y = JUMP
	pos = p
	if pos.y < -10.0:
		_respawn()
	under_water = _blk(floori(pos.x), floori(pos.y + EYE), floori(pos.z)) == WATER

	shake = maxf(shake - dt * 2.0, 0.0)
	var eye := pos + Vector3(0, EYE, 0)
	cam.rotation = Vector3(pitch, yaw, 0)
	cam_back = 0.0
	if third:
		# Stand behind the figure, and come closer rather than sink into a wall.
		var back := cam.global_transform.basis.z
		# A little over the right shoulder, so the figure does not hide what is aimed at.
		eye += Vector3(0, 0.35, 0) + cam.global_transform.basis.x * 0.65
		cam_back = 4.6
		for i in range(1, 12):
			var q := eye + back * (4.6 * i / 11.0)
			if solid[_blk(floori(q.x), floori(q.y), floori(q.z))] == 1:
				cam_back = maxf(4.6 * (i - 1) / 11.0 - 0.2, 0.3)
				break
		eye += back * cam_back
	cam.position = eye + Vector3(rng.randf_range(-1, 1), rng.randf_range(-1, 1), 0) * shake * 0.25

	_update_hand(dt)


## The thing held in front of the camera, built from a few small boxes.
func _update_hand(dt: float) -> void:
	var it := hotbar[sel]
	if it != hand_item:
		hand_item = it
		_fill_item(hand, it)
		_fill_item(body_hand, it)
	hand.visible = riding == null and (not third or cam_back < 0.9)
	hand_kick = maxf(hand_kick - dt * 5.0, 0.0)
	hand.position = Vector3(0.4, -0.3 + hand_kick * 0.06, -0.75 + hand_kick * 0.08)
	hand.rotation = Vector3(0.12 + hand_kick * 0.5, 0.12, 0.0)
	if it == W_SWORD or it == W_PICK or it == W_HAMMER or it == W_BOLT:
		hand.rotation = Vector3(0.9 - hand_kick * 1.5, 0.3, 0.0)
	_update_body(dt)


## Builds the held thing, from a few small boxes, under the given node.
func _fill_item(into: Node3D, it: int) -> void:
	if true:
		for c in into.get_children():
			c.queue_free()
		var steel := Color(0.8, 0.84, 0.92)
		var dark := Color(0.14, 0.14, 0.18)
		var wood := Color(0.6, 0.4, 0.2)
		var parts: Array = [[Vector3.ONE * 0.12, Vector3.ZERO, Color(0.5, 0.3, 0.8)]]
		match it:
			W_PICK:
				parts = [[Vector3(0.04, 0.04, 0.5), Vector3.ZERO, wood], [Vector3(0.34, 0.05, 0.07), Vector3(0, 0, -0.24), steel]]
			W_SWORD:
				parts = [[Vector3(0.03, 0.07, 0.55), Vector3(0, 0, -0.3), steel], [Vector3(0.17, 0.04, 0.04), Vector3(0, 0, -0.02), Color(1.0, 0.8, 0.2)],
					[Vector3(0.035, 0.035, 0.14), Vector3(0, 0, 0.07), wood]]
			W_BLASTER, W_FREEZE:
				var body := Color(0.15, 0.5, 0.65) if it == W_BLASTER else Color(0.75, 0.88, 1.0)
				var glow := Color(0.6, 1.0, 1.0) if it == W_BLASTER else Color.WHITE
				parts = [[Vector3(0.07, 0.09, 0.34), Vector3.ZERO, body], [Vector3(0.04, 0.04, 0.22), Vector3(0, 0.015, -0.27), dark],
					[Vector3(0.06, 0.06, 0.04), Vector3(0, 0.015, -0.39), glow], [Vector3(0.055, 0.15, 0.07), Vector3(0, -0.11, 0.09), dark],
					[Vector3(0.02, 0.035, 0.05), Vector3(0, 0.062, -0.1), Color(1.0, 0.85, 0.2)], [Vector3(0.06, 0.075, 0.13), Vector3(0, -0.015, 0.23), dark],
					[Vector3(0.03, 0.03, 0.2), Vector3(0, -0.06, -0.08), glow]]
				if it == W_FREEZE:
					parts.append([Vector3(0.1, 0.1, 0.12), Vector3(0, 0.09, 0.06), Color(0.5, 0.75, 1.0)])
			W_ROCKET:
				parts = [[Vector3(0.13, 0.13, 0.5), Vector3.ZERO, Color(0.4, 0.55, 0.3)], [Vector3(0.1, 0.1, 0.1), Vector3(0, 0, -0.3), Color(0.95, 0.3, 0.2)],
					[Vector3(0.16, 0.16, 0.05), Vector3(0, 0, 0.24), dark], [Vector3(0.05, 0.14, 0.06), Vector3(0, -0.13, 0.02), dark],
					[Vector3(0.03, 0.06, 0.1), Vector3(0, 0.09, -0.08), dark]]
			W_HAMMER:
				parts = [[Vector3(0.045, 0.045, 0.5), Vector3.ZERO, wood], [Vector3(0.22, 0.16, 0.16), Vector3(0, 0, -0.24), steel]]
			W_HOOK:
				parts = [[Vector3(0.07, 0.09, 0.3), Vector3.ZERO, dark], [Vector3(0.055, 0.14, 0.07), Vector3(0, -0.1, 0.08), wood],
					[Vector3(0.03, 0.03, 0.2), Vector3(0, 0, -0.24), steel], [Vector3(0.2, 0.03, 0.03), Vector3(0, 0, -0.34), steel],
					[Vector3(0.03, 0.03, 0.1), Vector3(-0.09, 0, -0.3), steel], [Vector3(0.03, 0.03, 0.1), Vector3(0.09, 0, -0.3), steel]]
			W_PAINT:
				parts = [[Vector3(0.07, 0.09, 0.32), Vector3.ZERO, Color(0.9, 0.9, 0.95)], [Vector3(0.055, 0.14, 0.07), Vector3(0, -0.1, 0.09), dark],
					[Vector3(0.05, 0.05, 0.12), Vector3(0, 0.01, -0.22), dark], [Vector3(0.09, 0.09, 0.09), Vector3(0, 0.1, 0.02), COLORS[RED]],
					[Vector3(0.09, 0.09, 0.09), Vector3(0, 0.1, 0.12), COLORS[BLUE]], [Vector3(0.06, 0.06, 0.03), Vector3(0, 0.01, -0.29), COLORS[YELLOW]]]
			W_BOLT:
				parts = [[Vector3(0.03, 0.03, 0.45), Vector3.ZERO, wood], [Vector3(0.09, 0.09, 0.09), Vector3(0, 0, -0.26), Color(1.0, 0.9, 0.2)]]
			W_BOMB:
				parts = [[Vector3.ONE * 0.15, Vector3.ZERO, dark], [Vector3(0.03, 0.08, 0.03), Vector3(0, 0.11, 0), Color(1.0, 0.8, 0.2)]]
			_:
				if it < 100:
					parts[0][2] = COLORS[PINK] if it == RAINBOW else COLORS[it]
				elif it >= 300:
					parts[0][2] = Color(0.1, 0.5, 0.6)
		for part: Array in parts:
			var mi := MeshInstance3D.new()
			var bm := BoxMesh.new()
			bm.size = part[0]
			mi.mesh = bm
			mi.position = part[1]
			mi.material_override = _bit_mat(part[2])
			into.add_child(mi)


# --------------------------------------------------------------- character ----

func _limb(parent: Node3D, pivot: Vector3, size: Vector3, offset: Vector3, color: Color) -> Node3D:
	var n := Node3D.new()
	n.position = pivot
	parent.add_child(n)
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.position = offset
	mi.material_override = _bit_mat(color)
	n.add_child(mi)
	return n


## The player's own figure, seen when the camera stands behind it.
func _build_body() -> void:
	var skin := Color(0.96, 0.76, 0.6)
	var shirt := Color(1.0, 0.55, 0.15)
	var pants := Color(0.2, 0.35, 0.72)
	body = Node3D.new()
	add_child(body)
	for side in [-1.0, 1.0]:
		var leg := _limb(body, Vector3(side * 0.13, 0.75, 0), Vector3(0.24, 0.6, 0.24), Vector3(0, -0.3, 0), pants)
		_limb(leg, Vector3(0, -0.67, -0.03), Vector3(0.25, 0.16, 0.32), Vector3.ZERO, Color(0.15, 0.15, 0.2))
		body_legs.append(leg)
		var arm := _limb(body, Vector3(side * 0.37, 1.33, 0), Vector3(0.2, 0.42, 0.2), Vector3(0, -0.2, 0), shirt)
		_limb(arm, Vector3(0, -0.5, 0), Vector3(0.19, 0.2, 0.19), Vector3.ZERO, skin)
		body_arms.append(arm)
	_limb(body, Vector3(0, 1.05, 0), Vector3(0.52, 0.6, 0.28), Vector3.ZERO, shirt)
	_limb(body, Vector3(0, 1.0, -0.145), Vector3(0.2, 0.2, 0.02), Vector3.ZERO, Color(1.0, 0.9, 0.3))
	body_head = _limb(body, Vector3(0, 1.36, 0), Vector3(0.42, 0.42, 0.42), Vector3(0, 0.21, 0), skin)
	_limb(body_head, Vector3(0, 0.4, 0.02), Vector3(0.46, 0.14, 0.46), Vector3.ZERO, Color(0.2, 0.5, 0.9))
	_limb(body_head, Vector3(0, 0.36, -0.28), Vector3(0.4, 0.05, 0.16), Vector3.ZERO, Color(0.2, 0.5, 0.9))
	_limb(body_head, Vector3(0, 0.2, 0.2), Vector3(0.44, 0.3, 0.06), Vector3.ZERO, Color(0.35, 0.2, 0.1))
	for side in [-1.0, 1.0]:
		_limb(body_head, Vector3(side * 0.1, 0.24, -0.215), Vector3(0.08, 0.09, 0.02), Vector3.ZERO, Color(0.1, 0.1, 0.15))
	_limb(body_head, Vector3(0, 0.1, -0.215), Vector3(0.16, 0.04, 0.02), Vector3.ZERO, Color(0.7, 0.3, 0.3))
	body_hand = Node3D.new()
	body_hand.position = Vector3(0, -0.62, -0.08)
	body_hand.rotation.x = -PI * 0.5
	body_hand.scale = Vector3.ONE * 1.5
	body_arms[1].add_child(body_hand)
	chute = Node3D.new()
	body.add_child(chute)
	for part: Array in [[Vector3(1.8, 0.25, 1.8), Vector3(0, 3.3, 0), Color(0.95, 0.3, 0.25)], [Vector3(1.2, 0.25, 1.2), Vector3(0, 3.55, 0), Color.WHITE],
			[Vector3(0.04, 1.5, 0.04), Vector3(-0.6, 2.5, 0), Color(0.9, 0.9, 0.9)], [Vector3(0.04, 1.5, 0.04), Vector3(0.6, 2.5, 0), Color(0.9, 0.9, 0.9)]]:
		_limb(chute, part[1], part[0], Vector3.ZERO, part[2])


func _update_body(dt: float) -> void:
	# In a tight spot the camera is inside the figure, so the view is from the eyes instead.
	body.visible = (third and cam_back >= 0.9) or riding != null
	chute.visible = gliding and vel.y < 0.0
	if not body.visible:
		return
	var moving := Vector2(vel.x, vel.z).length()
	var sit := riding != null
	if sit:
		body.position = riding.pos + Vector3(0, [0.75, 0.75, 0.2, 1.3, 1.35][riding.kind], 0.0)
		body.rotation.y = riding.yaw
	else:
		body.position = pos
		body.rotation.y = yaw
		if on_ground or flying:
			walk_t += dt * moving * 2.2
	var swing := sin(walk_t) * clampf(moving / 4.0, 0.0, 1.0) * 0.8
	for i in 2:
		var dirn := 1.0 if i == 0 else -1.0
		body_legs[i].rotation.x = PI * 0.5 if sit else swing * dirn
		body_arms[i].rotation.x = 1.2 if sit else -swing * dirn
	# The right arm lifts whatever it holds and swings when it is used.
	body_arms[1].rotation.x = 1.25 + hand_kick * 0.9 if not sit else 1.2
	body_head.rotation.x = clampf(pitch * 0.6, -0.6, 0.6) if not sit else 0.0


# ---------------------------------------------------------------- vehicles ----

func _vpart(v: Veh, size: Vector3, at: Vector3, color: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.position = at
	mi.material_override = _bit_mat(color)
	v.node.add_child(mi)
	return mi


func _spawn_vehicle(kind: int, at: Vector3) -> void:
	if vehicles.size() >= 6:
		var old: Veh = vehicles[0] if vehicles[0] != riding else vehicles[1]
		old.node.queue_free()
		vehicles.erase(old)
	var v := Veh.new()
	v.kind = kind
	v.pos = at
	v.yaw = yaw
	v.node = Node3D.new()
	add_child(v.node)
	var dark := Color(0.1, 0.1, 0.12)
	var glass := Color(0.75, 0.92, 1.0)
	if kind == 0:
		_vpart(v, Vector3(1.5, 0.5, 2.7), Vector3(0, 0.55, 0), Color(0.9, 0.2, 0.2))
		_vpart(v, Vector3(1.3, 0.5, 1.3), Vector3(0, 1.05, 0.2), glass)
		_vpart(v, Vector3(1.34, 0.08, 1.34), Vector3(0, 1.32, 0.2), Color(0.7, 0.12, 0.12))
		for sx in [-0.75, 0.75]:
			for sz in [-0.85, 0.85]:
				v.spin.append(_vpart(v, Vector3(0.25, 0.6, 0.6), Vector3(sx, 0.3, sz), dark))
			_vpart(v, Vector3(0.3, 0.16, 0.06), Vector3(sx * 0.65, 0.62, -1.36), Color(1.0, 0.95, 0.5))
	elif kind == 1:
		_vpart(v, Vector3(0.9, 0.8, 3.2), Vector3(0, 0.7, 0), Color(0.95, 0.95, 1.0))
		_vpart(v, Vector3(0.7, 0.4, 0.9), Vector3(0, 1.2, -0.4), glass)
		_vpart(v, Vector3(4.6, 0.12, 1.0), Vector3(0, 0.75, -0.2), Color(0.2, 0.45, 0.95))
		_vpart(v, Vector3(1.8, 0.1, 0.6), Vector3(0, 0.9, 1.4), Color(0.2, 0.45, 0.95))
		_vpart(v, Vector3(0.12, 0.8, 0.6), Vector3(0, 1.4, 1.4), Color(0.9, 0.2, 0.2))
		_vpart(v, Vector3(0.3, 0.3, 0.3), Vector3(0, 0.7, -1.7), Color(0.9, 0.2, 0.2))
		v.spin.append(_vpart(v, Vector3(1.5, 0.12, 0.06), Vector3(0, 0.7, -1.88), dark))
		for sx in [-0.5, 0.5]:
			_vpart(v, Vector3(0.15, 0.35, 0.35), Vector3(sx, 0.18, -0.4), dark)
	elif kind == 3:
		var scale := Color(0.25, 0.7, 0.3)
		var belly := Color(0.95, 0.85, 0.4)
		_vpart(v, Vector3(0.9, 0.8, 2.4), Vector3(0, 0.9, 0), scale)
		_vpart(v, Vector3(0.7, 0.2, 2.0), Vector3(0, 0.45, 0), belly)
		_vpart(v, Vector3(0.5, 0.5, 0.9), Vector3(0, 1.3, -1.5), scale)
		_vpart(v, Vector3(0.62, 0.5, 0.85), Vector3(0, 1.6, -2.15), scale)
		_vpart(v, Vector3(0.4, 0.14, 0.3), Vector3(0, 1.42, -2.6), Color(0.15, 0.5, 0.25))
		_vpart(v, Vector3(0.4, 0.4, 1.3), Vector3(0, 0.9, 1.8), scale)
		_vpart(v, Vector3(0.22, 0.22, 0.9), Vector3(0, 0.95, 2.8), scale)
		_vpart(v, Vector3(0.5, 0.3, 0.3), Vector3(0, 1.0, 3.3), Color(0.9, 0.3, 0.2))
		for sx in [-1.0, 1.0]:
			_vpart(v, Vector3(0.1, 0.12, 0.04), Vector3(sx * 0.2, 1.72, -2.58), Color(1.0, 0.9, 0.2))
			_vpart(v, Vector3(0.08, 0.3, 0.08), Vector3(sx * 0.2, 1.98, -1.9), belly)
			v.spin.append(_vpart(v, Vector3(2.2, 0.08, 1.3), Vector3(sx * 1.5, 1.3, -0.1), Color(0.15, 0.5, 0.25)))
			for fz in [-0.8, 0.8]:
				_vpart(v, Vector3(0.22, 0.5, 0.22), Vector3(sx * 0.4, 0.25, fz), scale)
		for k in 4:
			_vpart(v, Vector3(0.12, 0.25, 0.25), Vector3(0, 1.4, -0.9 + k * 0.6), Color(0.9, 0.3, 0.2))
	elif kind == 4:
		var coat := Color(0.6, 0.38, 0.2)
		var mane := Color(0.25, 0.15, 0.08)
		_vpart(v, Vector3(0.7, 0.7, 1.7), Vector3(0, 1.15, 0), coat)
		_vpart(v, Vector3(0.4, 0.8, 0.45), Vector3(0, 1.7, -0.85), coat)
		_vpart(v, Vector3(0.42, 0.42, 0.8), Vector3(0, 2.05, -1.25), coat)
		_vpart(v, Vector3(0.12, 0.8, 0.5), Vector3(0, 1.85, -0.62), mane)
		_vpart(v, Vector3(0.14, 0.7, 0.14), Vector3(0, 1.0, 0.92), mane)
		_vpart(v, Vector3(0.72, 0.12, 0.6), Vector3(0, 1.52, 0.05), Color(0.8, 0.2, 0.2))
		for sx in [-1.0, 1.0]:
			_vpart(v, Vector3(0.08, 0.16, 0.08), Vector3(sx * 0.14, 2.3, -1.0), coat)
			_vpart(v, Vector3(0.06, 0.07, 0.02), Vector3(sx * 0.215, 2.1, -1.4), Color(0.05, 0.05, 0.1))
			for fz in [-0.6, 0.6]:
				var hip := Node3D.new()
				hip.position = Vector3(sx * 0.24, 0.85, fz)
				v.node.add_child(hip)
				var leg := _vpart(v, Vector3(0.2, 0.85, 0.2), Vector3(0, -0.42, 0), coat)
				leg.reparent(hip, false)
				v.spin.append(hip)
	else:
		_vpart(v, Vector3(1.5, 0.45, 3.0), Vector3(0, 0.25, 0), Color(0.6, 0.38, 0.2))
		_vpart(v, Vector3(1.1, 0.1, 2.4), Vector3(0, 0.5, 0), Color(0.8, 0.6, 0.35))
		_vpart(v, Vector3(0.9, 0.4, 0.5), Vector3(0, 0.3, -1.7), Color(0.6, 0.38, 0.2))
		_vpart(v, Vector3(0.1, 2.4, 0.1), Vector3(0, 1.7, -0.2), Color(0.4, 0.25, 0.12))
		_vpart(v, Vector3(0.06, 1.6, 1.3), Vector3(0, 1.95, 0.5), Color.WHITE)
	vehicles.append(v)
	_play("magic")
	_say("רכב מוכן! מתקרבים אליו ו%s" % ("נוגעים ב\"עולים לרכב\"" if touch_mode else "לוחצים R"))


func _toggle_ride() -> void:
	if riding != null:
		var side := Vector3(cos(riding.yaw), 0, -sin(riding.yaw))
		pos = riding.pos + side * 1.7 + Vector3(0, 0.6, 0)
		if _blocked(pos, PW, PH):
			pos = riding.pos + Vector3(0, 1.8, 0)
		vel = Vector3.ZERO
		riding.speed = 0.0
		riding = null
		pitch = -0.1
		_play("click")
	elif near_veh != null:
		riding = near_veh
		flying = false
		_play("click")
		_say("ג'ויסטיק – נוסעים ופונים" if touch_mode else "W/S – נוסעים  ·  A/D – פונים")
		if riding.kind == 1:
			_say("קפיצה – עולים  ·  החץ למטה – יורדים" if touch_mode else "רווח – עולים  ·  Shift – יורדים")
		elif riding.kind == 4:
			_say("החץ למעלה – הסוס קופץ" if touch_mode else "רווח – הסוס קופץ")
		elif riding.kind == 3:
			flying_hint = true
			_say("קפיצה – עולים  ·  הכפתור הגדול – יורקים אש" if touch_mode else "רווח – עולים  ·  Shift – יורדים  ·  קליק – יורקים אש")


func _update_vehicles(dt: float, active: bool) -> void:
	near_veh = null
	var best := 5.0
	for v in vehicles:
		var inp := Vector2.ZERO
		var up := false
		var down := false
		if v == riding and active:
			inp = _move_input()
			up = Input.is_physical_key_pressed(KEY_SPACE) or jump_touch != NO_TOUCH
			down = Input.is_physical_key_pressed(KEY_SHIFT) or down_touch != NO_TOUCH
		_drive(v, dt, inp, up, down)
		v.node.position = v.pos
		v.node.rotation.y = v.yaw
		for w in v.spin:
			if v.kind == 4:
				var stride := clampf(absf(v.speed) / 6.0, 0.0, 1.0)
				w.rotation.x = sin(Time.get_ticks_msec() * 0.016 + (0.0 if w.position.x * w.position.z > 0.0 else PI)) * 0.7 * stride
			elif v.kind == 3:
				w.rotation.z = sin(Time.get_ticks_msec() * 0.009) * 0.55 * signf(w.position.x)
			elif v.kind == 1:
				w.rotation.z += dt * (6.0 + absf(v.speed) * 2.0)
			else:
				w.rotation.x -= v.speed * dt * 3.0
		var dist := v.pos.distance_to(pos)
		if riding == null and dist < best:
			best = dist
			near_veh = v
	if riding == null:
		return
	# Driving over monsters knocks them flying.
	var fwd := Vector3(-sin(riding.yaw), 0, -cos(riding.yaw))
	if absf(riding.speed) > 5.0:
		for m in mobs.duplicate():
			if (m.pos - riding.pos).length() < 1.7 + m.size * 0.5:
				_hurt_mob(m, 4, fwd * signf(riding.speed) * 10.0 + Vector3(0, 8, 0))
	stats["drive"] = float(stats.get("drive", 0.0)) + absf(riding.speed) * dt
	pos = riding.pos
	vel = Vector3.ZERO
	yaw = riding.yaw
	under_water = false
	# The camera follows from behind and above, and comes closer rather than sink into a hill.
	var target := riding.pos + Vector3(0, 1.4, 0)
	var back := (-fwd * 6.5 + Vector3(0, 2.8, 0))
	var k := 1.0
	for i in range(1, 9):
		var q := target + back * (i / 8.0)
		if solid[_blk(floori(q.x), floori(q.y), floori(q.z))] == 1:
			k = maxf((i - 1) / 8.0, 0.15)
			break
	shake = maxf(shake - dt * 2.0, 0.0)
	cam.position = cam.position.lerp(target + back * k, minf(1.0, dt * 8.0))
	cam.look_at(target + fwd * 2.0, Vector3.UP)


func _drive(v: Veh, dt: float, inp: Vector2, up: bool, down: bool) -> void:
	var top: float = [14.0, 20.0, 11.0, 17.0, 16.0][v.kind]
	var here := _blk(floori(v.pos.x), floori(v.pos.y + 0.3), floori(v.pos.z))
	var below := _blk(floori(v.pos.x), floori(v.pos.y - 0.2), floori(v.pos.z))
	var afloat := here == WATER or below == WATER
	var want := inp.y * top
	if want < 0.0:
		want *= 0.45
	if v.kind == 0 and here == WATER:
		want *= 0.25
	if v.kind == 2 and not afloat:
		want *= 0.15
	v.speed = move_toward(v.speed, want, (12.0 if inp.y != 0.0 else 7.0) * dt)
	var grip := clampf(absf(v.speed) / 4.0, 0.0, 1.0)
	v.yaw -= inp.x * dt * 2.1 * grip * (1.0 if v.speed >= 0.0 else -1.0)
	var fwd := Vector3(-sin(v.yaw), 0, -cos(v.yaw))
	if v.kind == 3 and v != riding:
		# A dragon left in the air settles gently back to the ground.
		v.vy = lerpf(v.vy, -5.0, minf(1.0, dt * 3.0))
	elif (v.kind == 1 and absf(v.speed) > 5.0) or v.kind == 3:
		v.vy = lerpf(v.vy, ((1.0 if up else 0.0) - (1.0 if down else 0.0)) * 7.0, minf(1.0, dt * 4.0))
	elif v.kind == 2 and afloat:
		v.vy = 2.0 if _blk(floori(v.pos.x), floori(v.pos.y + 0.45), floori(v.pos.z)) == WATER else 0.0
	elif here == WATER:
		v.vy = maxf(v.vy - GRAVITY * 0.3 * dt, -2.0)
	else:
		v.vy = maxf(v.vy - GRAVITY * dt, -40.0)
		if v.kind == 4 and up and v.ground:
			v.vy = 11.0
			_play("jump")
	var w := 0.75
	var h := 1.1
	var p := v.pos
	for axis in [0, 2]:
		var before := p
		p[axis] += fwd[axis] * v.speed * dt
		if _blocked(p, w, h):
			# Cars climb a single step; everything else just stops.
			var stepped := p + Vector3(0, 1.05, 0)
			if v.kind != 1 and v.kind != 3 and v.ground and not _blocked(stepped, w, h):
				p = stepped
			else:
				p = before
				v.speed *= 0.5
	var oy := p.y
	p.y += v.vy * dt
	v.ground = false
	if _blocked(p, w, h):
		p.y = oy
		if v.vy < 0.0:
			v.ground = true
			var sn := floorf(oy + 0.001)
			if sn < oy and not _blocked(Vector3(p.x, sn, p.z), w, h):
				p.y = sn
		v.vy = 0.0
	if p.y < -5.0:
		p.y = SY
	v.pos = p


func _aim() -> Vector3:
	return -cam.global_transform.basis.z


# ----------------------------------------------------------------- actions ----

func _say(s: String) -> void:
	toast = s
	toast_t = 1.8


func _announce(s: String) -> void:
	big = s
	big_t = 2.5


## One "use" of what is in the hand: a block builds, the pickaxe digs, a weapon attacks,
## a magic item raises a whole building. dig: break whatever is held (right click).
func _act(o: Vector3, d: Vector3, dig: bool) -> void:
	var it := hotbar[sel]
	if riding != null and riding.kind == 3 and not dig:
		_dragon_fire()
		return
	if riding != null:
		o = riding.pos + Vector3(0, 1.6, 0)
	else:
		o += d * cam_back
	if it == W_PICK:
		dig = true
	elif it >= 200 and it < 300 and not dig:
		_attack(o, d, it)
		return
	var hit := _raycast(o, d, 12.0 if touch_mode else REACH)
	if hit.is_empty():
		return
	hand_kick = 1.0
	if dig:
		var b: Vector3i = hit[0]
		var id := _blk(b.x, b.y, b.z)
		if b.y == 0:
			_say("זו הרצפה של העולם, אי אפשר לשבור אותה")
			return
		if id == ANCIENT:
			_say("אבן עתיקה – אי אפשר לשבור. צריך למצוא את הדרך!")
			_play("tick")
			return
		if id == CHEST:
			_say("מתקרבים לתיבה כדי לפתוח אותה")
			return
		if id == ORE_GOLD or id == ORE_GEM:
			# Not remembered for undo, so that an ore pays only once.
			_setb(b.x, b.y, b.z, AIR, false)
			_gain(4 if id == ORE_GOLD else 10)
			_say("עפרת זהב! +4 מטבעות" if id == ORE_GOLD else "יהלום! +10 מטבעות")
			_stat("dug")
			_burst(Vector3(b) + Vector3.ONE * 0.5, COLORS[id], 12)
			_play("break")
			return
		_setb(b.x, b.y, b.z, AIR)
		_commit()
		_stat("dug")
		_burst(Vector3(b) + Vector3.ONE * 0.5, COLORS[id], 8)
		_play("break")
		return
	var c: Vector3i = hit[1]
	if it >= 300:
		_spawn_vehicle(it - 300, Vector3(c.x + 0.5, c.y + 0.1, c.z + 0.5))
		return
	if it >= 100:
		_start_stamp(it, c)
		_stat("stamps")
		return
	if not _inside(c.x, c.y, c.z):
		_say("כאן אי אפשר לבנות")
		return
	if c.x == floori(pos.x) and c.z == floori(pos.z) and c.y >= floori(pos.y) and c.y <= floori(pos.y + PH):
		# Building where you stand lifts you on top of the new block.
		if _blocked(Vector3(pos.x, c.y + 1.0, pos.z), PW, PH):
			return
		pos.y = c.y + 1.0
		vel.y = 0.0
	_setb(c.x, c.y, c.z, it)
	_commit()
	_stat("placed")
	_play("place")
	if it == BOOM:
		_light_fuse(c, 2.5)
	elif it == FIREWORK:
		rockets.append([Vector3(c) + Vector3.ONE * 0.5, 0.5, c, null])


func _attack(o: Vector3, d: Vector3, it: int) -> void:
	if cool > 0.0:
		return
	hand_kick = 1.0
	if it == W_SWORD:
		cool = 0.3
		_play("swing")
		# A flash in front of the blade, so that every swing can be seen.
		_burst(o + d * 1.8 - Vector3(0, 0.3, 0), Color(1.0, 1.0, 1.0), 4)
		for m in mobs.duplicate():
			var to: Vector3 = m.pos + Vector3(0, m.size * 0.5, 0) - o
			if to.length() < 3.3 + m.size * 0.5 and d.dot(to.normalized()) > 0.55:
				_hurt_mob(m, 2, d * 7.0 + Vector3(0, 5, 0))
		return
	if it == W_HAMMER:
		# A slam that throws back everything standing close.
		cool = 0.8
		shake = 0.5
		_play("smash")
		_burst(o + d * 1.5 - Vector3(0, 1.0, 0), Color(0.8, 0.8, 0.85), 14)
		for m in mobs.duplicate():
			var away: Vector3 = m.pos - pos
			if away.length() < 4.6 + m.size * 0.5:
				away.y = 0.0
				_hurt_mob(m, 3, away.normalized() * 10.0 + Vector3(0, 8, 0))
		return
	if it == W_HOOK:
		cool = 0.5
		_play("zap")
		var grab := _raycast(o, d, 42.0)
		if grab.is_empty() or riding != null:
			_beam(o + d * 1.5 - Vector3(0, 0.4, 0), o + d * 9.0)
			_say("הוו צריך משהו להיתפס בו")
			return
		hook_to = Vector3(grab[1]) + Vector3.ONE * 0.5
		hook_t = 2.5
		flying = false
		return
	if it == W_PAINT:
		cool = 0.25
		var shade: int = [RED, ORANGE, YELLOW, GREEN, BLUE, PURPLE, PINK][paint_i % 7]
		paint_i += 1
		_shoot(5, o + d * 0.6, d * 30.0, COLORS[shade], 0.16)
		shots.back().tint = shade
		_play("ice")
		return
	if it == W_BOLT:
		# Lightning strikes the monster aimed at, then jumps to two more nearby.
		cool = 0.8
		_play("bolt")
		var from := o + d * 1.6 - Vector3(0, 0.4, 0)
		var target: Mob = null
		var best := 30.0
		for m in mobs:
			var to: Vector3 = m.pos + Vector3(0, m.size * 0.5, 0) - o
			if to.length() < best and d.dot(to.normalized()) > 0.9:
				best = to.length()
				target = m
		if target == null:
			_beam(from, o + d * 7.0)
			return
		var struck: Array[Mob] = []
		while target != null and struck.size() < 3:
			struck.append(target)
			var at := target.pos + Vector3(0, target.size * 0.5, 0)
			_beam(from, at)
			from = at
			var next: Mob = null
			var near := 8.0
			for m in mobs:
				if not struck.has(m) and m.pos.distance_to(target.pos) < near:
					near = m.pos.distance_to(target.pos)
					next = m
			target = next
		for m in struck:
			_hurt_mob(m, 3, Vector3(0, 6, 0))
		return
	var kind := 0
	var speed := 34.0
	var color := Color(0.5, 1.0, 1.0)
	var radius := 0.13
	cool = 0.22
	if it == W_BOMB:
		kind = 1
		speed = 17.0
		color = Color(0.1, 0.1, 0.13)
		radius = 0.22
		cool = 0.55
	elif it == W_FREEZE:
		kind = 2
		speed = 28.0
		color = Color(0.85, 0.95, 1.0)
		radius = 0.17
		cool = 0.35
	elif it == W_ROCKET:
		kind = 3
		speed = 24.0
		color = Color(0.95, 0.3, 0.2)
		radius = 0.2
		cool = 0.7
	_shoot(kind, o + d * 0.6, d * speed + (Vector3(0, 3.5, 0) if kind == 1 else Vector3.ZERO), color, radius)
	_play(["zap", "throw", "ice", "throw"][kind])


func _shoot(kind: int, from: Vector3, v: Vector3, color: Color, radius: float) -> void:
	var s := Shot.new()
	s.kind = kind
	s.pos = from
	s.vel = v
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = radius
	sm.height = radius * 2.0
	sm.radial_segments = 8
	sm.rings = 4
	mi.mesh = sm
	mi.material_override = _bit_mat(color)
	mi.position = from
	add_child(mi)
	s.node = mi
	shots.append(s)


## A short-lived straight flash between two points.
func _beam(a: Vector3, b: Vector3) -> void:
	var d := b - a
	if d.length() < 0.05:
		return
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(0.09, 0.09, d.length())
	mi.mesh = bm
	mi.material_override = _bit_mat(Color(1.0, 0.95, 0.4))
	add_child(mi)
	mi.look_at_from_position((a + b) * 0.5, b, Vector3.RIGHT if absf(d.normalized().y) > 0.98 else Vector3.UP)
	beams.append([mi, 0.14])
	_burst(b, Color(1.0, 0.95, 0.4), 3)


func _update_shots(dt: float) -> void:
	var bi := beams.size() - 1
	while bi >= 0:
		beams[bi][1] -= dt
		if beams[bi][1] <= 0.0:
			beams[bi][0].queue_free()
			beams.remove_at(bi)
		bi -= 1
	for s in shots.duplicate():
		s.life -= dt
		if s.kind == 1:
			s.vel.y -= GRAVITY * 0.7 * dt
		s.pos += s.vel * dt
		s.node.position = s.pos
		var done: bool = s.life <= 0.0 or s.pos.y < 0.0
		var target: Mob = null
		var back: Vector3 = s.vel.normalized()
		if s.kind == 4:
			if (pos + Vector3(0, 0.9, 0)).distance_to(s.pos) < 0.75:
				_hurt_player(1, back)
				done = true
		else:
			for m in mobs:
				if (m.pos + Vector3(0, m.size * 0.5, 0)).distance_to(s.pos) < m.size * 0.6 + 0.3:
					target = m
		var cell := Vector3i(floori(s.pos.x), floori(s.pos.y), floori(s.pos.z))
		var wall := solid[_blk(cell.x, cell.y, cell.z)] == 1
		if target == null and not wall and not done:
			continue
		s.node.queue_free()
		shots.erase(s)
		match s.kind:
			1:
				_explode(s.pos - back * 0.4, 2.6)
			2:
				_burst(s.pos, Color(0.85, 0.95, 1.0), 8)
				if target != null:
					target.frozen = 1.0 if target.kind == 9 else 4.5
					_hurt_mob(target, 1, Vector3.ZERO)
			3:
				_blast(s.pos - back * 0.4, 3.2)
			4:
				_burst(s.pos, Color(1.0, 0.5, 0.1), 5)
			5:
				_burst(s.pos, COLORS[s.tint], 10)
				if target != null:
					target.base = COLORS[s.tint]
					_hurt_mob(target, 1, Vector3.ZERO)
				else:
					_paint(s.pos - back * 0.3, s.tint)
			_:
				if target != null:
					_hurt_mob(target, 2, back * 5.0 + Vector3(0, 3, 0))
				_burst(s.pos, Color(0.5, 1.0, 1.0), 4)


## A splash of paint: plain blocks close by take the colour.
func _paint(c: Vector3, shade: int) -> void:
	for dy in range(-1, 2):
		for dz in range(-1, 2):
			for dx in range(-1, 2):
				var x := floori(c.x) + dx
				var y := floori(c.y) + dy
				var z := floori(c.z) + dz
				var id := _blk(x, y, z)
				if id >= GRASS and id <= BLACK and id != GLASS and id != WATER and absi(dx) + absi(dy) + absi(dz) < 3:
					_setb(x, y, z, shade)
	_commit()
	_play("place")


func _dragon_fire() -> void:
	if cool > 0.0:
		return
	cool = 0.45
	var fwd := Vector3(-sin(riding.yaw), 0, -cos(riding.yaw))
	var from := riding.pos + fwd * 2.8 + Vector3(0, 1.5, 0)
	var dir := (fwd + Vector3(0, -0.2, 0)).normalized()
	var best := 34.0
	for m in mobs:
		var to: Vector3 = m.pos + Vector3(0, m.size * 0.5, 0) - from
		if to.length() < best and fwd.dot(to.normalized()) > 0.35:
			best = to.length()
			dir = to.normalized()
	_shoot(3, from, dir * 28.0, Color(1.0, 0.5, 0.1), 0.32)
	_play("spit")


## An explosion that hurts monsters and leaves the blocks alone.
func _blast(c: Vector3, rad: float) -> void:
	_burst(c, Color(1.0, 0.6, 0.1), 16)
	_burst(c, Color(1.0, 0.9, 0.3), 8)
	_play("boom")
	if (pos + Vector3(0, 0.9, 0)).distance_to(c) < rad + 5.0:
		shake = 0.6
	for m in mobs.duplicate():
		var to: Vector3 = m.pos - c
		if to.length() < rad + m.size * 0.5:
			_hurt_mob(m, 6, to.normalized() * 8.0 + Vector3(0, 7, 0))


func _light_fuse(p: Vector3i, t: float) -> void:
	for f in fuses:
		if f.p == p:
			return
	var f := Fuse.new()
	f.p = p
	f.t = t
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3.ONE * 1.03
	mi.mesh = bm
	mi.material_override = _unshaded(Color(1, 1, 1, 0.5))
	mi.position = Vector3(p) + Vector3.ONE * 0.5
	add_child(mi)
	f.node = mi
	fuses.append(f)
	_play("fuse")


func _update_fuses(dt: float) -> void:
	var i := fuses.size() - 1
	while i >= 0:
		var f := fuses[i]
		i -= 1
		f.t -= dt
		f.node.visible = fmod(f.t, 0.3) > 0.15
		f.node.scale = Vector3.ONE * (1.0 + maxf(0.3 - f.t, 0.0))
		var still := _blk(f.p.x, f.p.y, f.p.z) == BOOM
		if f.t <= 0.0 or not still:
			f.node.queue_free()
			fuses.erase(f)
			if still:
				_setb(f.p.x, f.p.y, f.p.z, AIR)
				_explode(Vector3(f.p) + Vector3.ONE * 0.5, 3.6)


func _explode(c: Vector3, rad: float) -> void:
	var r := ceili(rad)
	var cx := floori(c.x)
	var cy := floori(c.y)
	var cz := floori(c.z)
	for dy in range(-r, r + 1):
		for dz in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if dx * dx + dy * dy + dz * dz > rad * rad:
					continue
				var id := _blk(cx + dx, cy + dy, cz + dz)
				if id == AIR or id == WATER or id == ANCIENT or id == CHEST or not _inside(cx + dx, cy + dy, cz + dz):
					continue
				if id == BOOM:
					_light_fuse(Vector3i(cx + dx, cy + dy, cz + dz), rng.randf_range(0.25, 0.6))
				else:
					_setb(cx + dx, cy + dy, cz + dz, AIR)
					if rng.randf() < 0.12:
						_burst(Vector3(cx + dx, cy + dy, cz + dz), COLORS[id], 1)
	_commit()
	_burst(c, Color(1.0, 0.6, 0.1), 16)
	_burst(c, Color(1.0, 0.9, 0.3), 10)
	_play("boom")
	for m in mobs.duplicate():
		var to: Vector3 = m.pos - c
		if to.length() < rad + 1.8:
			_hurt_mob(m, 10, to.normalized() * 8.0 + Vector3(0, 7, 0))
	var me := pos + Vector3(0, 0.9, 0) - c
	if me.length() < rad + 4.0:
		shake = 1.0
		vel += me.normalized() * 9.0 * (1.0 - me.length() / (rad + 4.0)) + Vector3(0, 4, 0)


func _rot(v: Vector3i, turns: int) -> Vector3i:
	for i in turns:
		v = Vector3i(v.z, v.y, -v.x)
	return v


func _start_stamp(it: int, at: Vector3i) -> void:
	if not stamp_q.is_empty():
		return
	# Turn the building so that its door faces the player.
	var to := Vector2(pos.x - at.x - 0.5, pos.z - at.z - 0.5)
	var turns := 0
	if absf(to.x) > absf(to.y):
		turns = 3 if to.x > 0 else 1
	elif to.y > 0:
		turns = 2
	var list: Array = []
	match it:
		ST_HOUSE:
			for z in range(-3, 4):
				for x in range(-3, 4):
					list.append([Vector3i(x, 0, z), PLANKS])
			for y in range(1, 5):
				for z in range(-3, 4):
					for x in range(-3, 4):
						if absi(x) != 3 and absi(z) != 3:
							continue
						var id := PLANKS
						if absi(x) == 3 and absi(z) == 3:
							id = LOG
						elif x == 0 and z == -3 and y <= 2:
							continue
						elif (y == 2 or y == 3) and (absi(x) <= 1 or absi(z) <= 1) and z != -3:
							id = GLASS
						list.append([Vector3i(x, y, z), id])
			list.append([Vector3i(0, 4, 0), LAMP])
			for i in 5:
				for z in range(-4 + i, 5 - i):
					for x in range(-4 + i, 5 - i):
						list.append([Vector3i(x, 5 + i, z), BRICK])
		ST_TOWER:
			for y in 14:
				for z in range(-2, 3):
					for x in range(-2, 3):
						var wall := absi(x) == 2 or absi(z) == 2
						if not wall:
							if y == 0 or y == 13:
								list.append([Vector3i(x, y, z), PLANKS])
							continue
						if x == 0 and z == -2 and (y == 1 or y == 2):
							continue
						var glass := (y == 5 or y == 10) and (x == 0 or z == 0)
						list.append([Vector3i(x, y, z), GLASS if glass else SBRICK])
			for z in range(-2, 3):
				for x in range(-2, 3):
					if (absi(x) == 2 or absi(z) == 2) and (x + z) % 2 == 0:
						list.append([Vector3i(x, 14, z), SBRICK])
			for y in range(14, 17):
				list.append([Vector3i(0, y, 0), LOG])
			list.append([Vector3i(0, 17, 0), RED])
			list.append([Vector3i(1, 17, 0), RED])
		ST_TREE:
			for y in 8:
				list.append([Vector3i(0, y, 0), LOG])
			for y in range(5, 14):
				for z in range(-4, 5):
					for x in range(-4, 5):
						var dd := x * x + (y - 9) * (y - 9) + z * z
						if dd <= 17 and not (x == 0 and z == 0 and y < 8):
							list.append([Vector3i(x, y, z), RED if dd > 12 and rng.randf() < 0.08 else LEAVES])
		ST_RAINBOW:
			turns += 1
			for u in range(-14, 15):
				for w in range(0, 15):
					var rr := roundi(sqrt(float(u * u + w * w)))
					if rr >= 9 and rr <= 14:
						list.append([Vector3i(0, w, u), RAINBOW_IDS[14 - rr]])
		ST_PYRAMID:
			for y in 7:
				var hw := 6 - y
				for z in range(-hw, hw + 1):
					for x in range(-hw, hw + 1):
						if absi(x) == hw or absi(z) == hw:
							list.append([Vector3i(x, y, z), GOLD if y == 6 else SAND])
	for e: Array in list:
		stamp_q.append([at + _rot(e[0], turns % 4), e[1]])
	_play("magic")
	_say(NAMES[it])


func _update_stamp() -> void:
	if stamp_q.is_empty():
		return
	var n := maxi(3, stamp_q.size() / 40)
	for i in n:
		if stamp_q.is_empty():
			break
		var e: Array = stamp_q.pop_front()
		var p: Vector3i = e[0]
		var id := _blk(p.x, p.y, p.z)
		if (id == AIR or id == WATER or id == LEAVES) and _inside(p.x, p.y, p.z):
			_setb(p.x, p.y, p.z, e[1])
	_play("tick")
	if stamp_q.is_empty():
		_commit()


# -------------------------------------------------------------------- mobs ----

func _part(m: Mob, size: Vector3, at: Vector3, color: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = _bit_mat(color)
	mi.position = at
	m.node.add_child(mi)
	return mi


## A box hanging from a pivot, so that it can swing.
func _mlimb(m: Mob, pivot: Vector3, size: Vector3, offset: Vector3, mat: Material) -> Node3D:
	var n := Node3D.new()
	n.position = pivot
	m.node.add_child(n)
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.position = offset
	mi.material_override = mat
	n.add_child(mi)
	return n


## kind: 0 green, 1 quick orange, 2 giant, 3 flyer, 4 fire spitter, 5 exploder,
## 6 armoured, 7 splitter, 8 the little ones a splitter leaves behind.
func _spawn_mob(kind: int, at: Vector3 = Vector3.INF) -> void:
	var m := Mob.new()
	m.kind = kind
	if at == Vector3.INF:
		var a := rng.randf() * TAU
		var dist := rng.randf_range(13.0, 21.0)
		var x := clampi(floori(pos.x + cos(a) * dist), 2, SX - 3)
		var z := clampi(floori(pos.z + sin(a) * dist), 2, SZ - 3)
		at = Vector3(x + 0.5, colmax[z * SX + x] + (7.0 if kind == 3 else 1.5), z + 0.5)
	m.pos = at
	m.base = Color(0.35, 0.85, 0.3)
	match kind:
		1:
			m.base = Color(1.0, 0.55, 0.1)
			m.size = 0.7
			m.hp = 2
			m.speed = 4.8
		2:
			m.base = Color(0.65, 0.25, 0.9)
			m.size = 1.9
			m.hp = 12
			m.speed = 3.0
			m.hurts = 2
		3:
			m.base = Color(0.3, 0.85, 0.95)
			m.size = 0.7
			m.hp = 2
			m.speed = 4.2
		4:
			m.base = Color(0.9, 0.25, 0.3)
			m.hp = 3
			m.speed = 2.6
		5:
			m.base = Color(0.22, 0.22, 0.28)
			m.size = 0.8
			m.hp = 2
			m.speed = 4.6
		6:
			m.base = Color(0.6, 0.62, 0.68)
			m.size = 1.2
			m.hp = 9
			m.speed = 2.3
			m.hurts = 2
		7:
			m.base = Color(0.15, 0.55, 0.35)
			m.size = 1.4
			m.hp = 5
			m.speed = 3.0
		8:
			m.size = 0.55
			m.hp = 1
			m.speed = 4.4
		10:
			m.base = Color(1.0, 0.82, 0.2)
			m.size = 0.62
			m.hp = 2
			m.speed = 9.0
			m.hurts = 0
			m.summon = 35.0
		9:
			m.base = Color(0.6, 0.1, 0.15)
			m.size = 3.0
			m.hp = 45
			m.speed = 3.4
			m.hurts = 3
	# Every new world's monsters are tougher.
	m.hp = ceili(m.hp * (1.0 + 0.4 * (world_no - 1)))
	# The figures stand about as tall as the player.
	m.size *= 1.45
	if night and kind != 10:
		m.hp = ceili(m.hp * 1.5)
	m.node = Node3D.new()
	m.mat = _unshaded(m.base)
	# A small figure: legs, body, arms held out in front, and a head. Skin takes the monster's
	# colour (and its hit flash); the clothes are a darker shade of it.
	var cloth := _bit_mat(m.base.darkened(0.5))
	var dark := Color(0.05, 0.05, 0.1)
	for side in [-1.0, 1.0]:
		m.legs.append(_mlimb(m, Vector3(side * 0.12, 0.4, 0), Vector3(0.2, 0.4, 0.2), Vector3(0, -0.2, 0), cloth))
		m.arms.append(_mlimb(m, Vector3(side * 0.31, 0.7, 0), Vector3(0.15, 0.36, 0.15), Vector3(0, -0.18, 0), m.mat))
		_part(m, Vector3(0.1, 0.1, 0.02), Vector3(side * 0.09, 0.93, -0.185), Color.WHITE)
		_part(m, Vector3(0.05, 0.06, 0.02), Vector3(side * 0.08, 0.92, -0.195), dark)
		_part(m, Vector3(0.13, 0.03, 0.02), Vector3(side * 0.09, 1.0, -0.19), dark).rotation.z = -side * 0.4
		if kind == 3:
			_part(m, Vector3(0.55, 0.05, 0.32), Vector3(side * 0.5, 0.66, 0.12), Color(0.2, 0.6, 0.75))
	_mlimb(m, Vector3(0, 0.57, 0), Vector3(0.46, 0.34, 0.26), Vector3.ZERO, cloth)
	_mlimb(m, Vector3(0, 0.9, 0), Vector3(0.36, 0.34, 0.36), Vector3.ZERO, m.mat)
	_part(m, Vector3(0.18, 0.04, 0.02), Vector3(0, 0.8, -0.185), dark)
	if kind == 10:
		_part(m, Vector3(0.34, 0.36, 0.22), Vector3(0, 0.6, 0.24), Color(0.5, 0.32, 0.15))
		_part(m, Vector3(0.3, 0.14, 0.3), Vector3(0, 1.14, 0), Color(0.2, 0.6, 0.25))
	if kind == 9:
		_part(m, Vector3(0.42, 0.08, 0.42), Vector3(0, 1.1, 0), Color(1.0, 0.85, 0.2))
		for cx in [-0.17, 0.0, 0.17]:
			_part(m, Vector3(0.07, 0.12, 0.07), Vector3(cx, 1.2, -0.17), Color(1.0, 0.85, 0.2))
			_part(m, Vector3(0.07, 0.12, 0.07), Vector3(cx, 1.2, 0.17), Color(1.0, 0.85, 0.2))
		_part(m, Vector3(0.5, 0.55, 0.04), Vector3(0, 0.45, 0.17), Color(0.75, 0.1, 0.15))
	if kind == 4:
		_part(m, Vector3(0.16, 0.12, 0.08), Vector3(0, 0.8, -0.2), Color(1.0, 0.6, 0.1))
	elif kind == 5:
		_part(m, Vector3(0.06, 0.2, 0.06), Vector3(0, 1.17, 0), Color(1.0, 0.85, 0.2))
	elif kind == 6:
		_part(m, Vector3(0.42, 0.14, 0.42), Vector3(0, 1.05, 0), Color(0.35, 0.37, 0.42))
		_part(m, Vector3(0.5, 0.3, 0.3), Vector3(0, 0.6, 0), Color(0.35, 0.37, 0.42))
	elif kind == 7:
		_part(m, Vector3(0.04, 0.36, 0.38), Vector3(0, 0.9, 0), Color(0.05, 0.25, 0.15))
	add_child(m.node)
	mobs.append(m)


## Monsters that fight; the gold goblin only runs.
func _fighters() -> int:
	var n := 0
	for m in mobs:
		if m.kind != 10:
			n += 1
	return n


func _hurt_mob(m: Mob, dmg: int, push: Vector3) -> void:
	if not mobs.has(m):
		return
	m.hp -= (dmg + (level - 1) / 3) * (3 if power_t > 0.0 else 1)
	m.flash = 0.15
	if push != Vector3.ZERO:
		m.vel = push
		m.ground = false
	if m.hp > 0:
		_play("hit")
		return
	_kill_mob(m)


func _kill_mob(m: Mob) -> void:
	_burst(m.pos + Vector3(0, m.size * 0.5, 0), m.base, 14 if m.size < 1.5 else 30)
	_play("pop")
	m.node.queue_free()
	mobs.erase(m)
	if m.kind == 10:
		_gain(40)
		fireworks = 2.5
		_announce("תפסתם את שדון הזהב!  +40 מטבעות")
		_play("win")
		return
	kills += 1
	_stat("kills")
	if m.kind != 9 and rng.randf() < 0.28:
		_drop(m.pos + Vector3(0, 0.8, 0), rng.randi() % 3)
	_gain((25 if m.kind == 2 else 3) * (2 if night else 1))
	_earn(20 if m.kind == 9 else (5 if m.kind == 2 else 1))
	if m.kind == 9:
		_king_down(m.pos)
		return
	if m.kind == 7:
		for side in [-0.5, 0.5]:
			_spawn_mob(8, m.pos + Vector3(side, 0.3, 0))
	if _fighters() == 0:
		# Guards and other monsters met outside a wave end quietly.
		if wave > 0:
			_announce("ניצחתם את גל %d!  +10 מטבעות" % wave)
			_gain(10)
		stats["wave"] = maxi(int(stats.get("wave", 0)), wave)
		hp = mini(hp + 3, max_hp)
		wave_t = 9.0
		_play("win")


func _clear_mobs() -> void:
	for m in mobs:
		m.node.queue_free()
	mobs.clear()
	for s in shots:
		s.node.queue_free()
	shots.clear()


func _hurt_player(dmg: int, dir: Vector3) -> void:
	if invuln > 0.0:
		return
	invuln = 1.0
	hurt_flash = 1.0
	hp -= dmg
	vel += Vector3(dir.x, 0, dir.z).normalized() * 8.0 + Vector3(0, 5, 0)
	shake = 0.5
	_play("ouch")
	if hp <= 0:
		_clear_mobs()
		hp = max_hp
		wave = 0
		wave_t = 8.0
		_respawn()
		_announce("אוי! מתחילים שוב מגל 1")


func _start_wave() -> void:
	wave += 1
	const FRESH := {
		2: "חדש: כתומים מהירים", 3: "חדש: מעופפים", 4: "חדש: יורקי אש",
		5: "חדש: מתפוצצים, ואיתם ענק!", 6: "חדש: משוריינים", 7: "חדש: מתפצלים",
	}
	var pool: Array[int] = [0]
	for k: int in [1, 3, 4, 5, 6, 7]:
		if wave >= [0, 2, 0, 3, 4, 5, 6, 7][k]:
			pool.append(k)
	var count := mini(2 + wave, 10)
	if wave % 5 == 0:
		_spawn_mob(2)
		count = 4
	for i in count:
		var k: int = pool.back() if i == 0 else (0 if rng.randf() < 0.4 else pool[rng.randi() % pool.size()])
		_spawn_mob(k)
	_announce("גל %d מגיע!" % wave)
	if FRESH.has(wave) and not seen_kinds.has(wave):
		seen_kinds[wave] = true
		toast = FRESH[wave]
		toast_t = 4.5
	_play("wave")


func _update_mobs(dt: float) -> void:
	invuln = maxf(invuln - dt, 0.0)
	hurt_flash = maxf(hurt_flash - dt * 2.0, 0.0)
	if not mobs_on:
		return
	if hp < max_hp:
		regen += dt
		if regen > 7.0:
			regen = 0.0
			hp += 1
	# Now and then a gold goblin turns up with a sack of coins and runs for it.
	goblin_t -= dt
	if goblin_t <= 0.0:
		goblin_t = rng.randf_range(70.0, 110.0)
		if pos.y > 8.0 and riding == null:
			var ga := rng.randf() * TAU
			_spawn_mob(10, _on_ground(pos.x + cos(ga) * 11.0, pos.z + sin(ga) * 11.0))
			toast = "שדון הזהב! תפסו אותו לפני שיברח עם המטבעות"
			toast_t = 5.0
			_play("coin")
	var crowned := _stars_here() >= 5 and portal_pos == Vector3.INF
	if crowned:
		var has_king := false
		for m in mobs:
			if m.kind == 9:
				has_king = true
		if not has_king:
			king_t -= dt
			if king_t <= 0.0:
				king_t = 6.0
				var a := rng.randf() * TAU
				_spawn_mob(9, _on_ground(pos.x + cos(a) * 12.0, pos.z + sin(a) * 12.0))
				_announce("מלך המפלצות הגיע!")
				_play("wave")
	elif _fighters() == 0 and portal_pos == Vector3.INF:
		wave_t -= dt
		if wave_t <= 0.0:
			_start_wave()
	for m: Mob in mobs.duplicate():
		if not mobs.has(m):
			continue
		var w: float = m.size * 0.42
		var to: Vector3 = pos - m.pos
		var height := to.y
		to.y = 0.0
		var dist := to.length()
		var dir := to / maxf(dist, 0.01)
		var awake := m.frozen <= 0.0
		m.frozen = maxf(m.frozen - dt, 0.0)
		m.hop_t -= dt
		if m.kind == 3:
			# Flyers glide to head height and dive in.
			var want := Vector3.ZERO
			if awake:
				want = (pos + Vector3(0, 1.3 + sin(m.hop_t * 3.0) * 0.4, 0) - m.pos).normalized() * m.speed
			m.vel = m.vel.lerp(want, minf(1.0, dt * 2.5))
		else:
			var go := dir
			if m.kind == 10:
				go = -dir
				m.summon -= dt
				if m.summon <= 0.0:
					_burst(m.pos + Vector3(0, 0.5, 0), m.base, 8)
					m.node.queue_free()
					mobs.erase(m)
					_say("שדון הזהב ברח...")
					continue
			if m.kind == 9 and awake:
				# The king throws fire and calls helpers.
				m.summon -= dt
				if m.summon <= 0.0 and mobs.size() < 9:
					m.summon = 8.0
					for side in [-2.0, 2.0]:
						_spawn_mob(1 if rng.randf() < 0.5 else 0, m.pos + Vector3(side, 1.0, 0))
			if m.kind == 4 or m.kind == 9:
				# Fire spitters keep their distance.
				if m.kind == 4 and dist < 7.0:
					go = -dir
				elif m.kind == 4 and dist < 12.0:
					go = Vector3.ZERO
				m.shoot_t -= dt
				if m.shoot_t <= 0.0 and awake and dist < 24.0:
					m.shoot_t = 2.6
					var from: Vector3 = m.pos + Vector3(0, m.size * 0.6, 0)
					_shoot(4, from, (pos + Vector3(0, 1.0, 0) - from).normalized() * 11.0, Color(1.0, 0.5, 0.1), 0.2)
					_play("spit")
			var wet := _blk(floori(m.pos.x), floori(m.pos.y + 0.3), floori(m.pos.z)) == WATER
			if wet:
				m.vel.y = 3.0
				m.vel.x = go.x * m.speed * 0.6 if awake else 0.0
				m.vel.z = go.z * m.speed * 0.6 if awake else 0.0
			elif m.ground:
				m.vel.x = 0.0
				m.vel.z = 0.0
				if m.hop_t <= 0.0 and awake and m.fuse < 0.0:
					m.hop_t = rng.randf_range(0.25, 0.6)
					m.vel = go * m.speed + Vector3(0, 10.5 if m.stuck else 7.5, 0)
					m.stuck = false
					m.squash = 1.35
			else:
				m.vel.y = maxf(m.vel.y - GRAVITY * dt, -40.0)
		var p: Vector3 = m.pos
		p.x += m.vel.x * dt
		if _blocked(p, w, m.size):
			p.x = m.pos.x
			m.stuck = true
		p.z += m.vel.z * dt
		if _blocked(p, w, m.size):
			p.z = m.pos.z
			m.stuck = true
		var oy := p.y
		p.y += m.vel.y * dt
		var was: bool = m.ground
		m.ground = false
		if _blocked(p, w, m.size):
			p.y = oy
			if m.kind == 3:
				m.vel.y = 3.0
			elif m.vel.y < 0.0:
				m.ground = true
				if not was:
					m.squash = 0.7
					if _blk(floori(p.x), floori(p.y - 0.5), floori(p.z)) == TRAMP:
						m.vel.y = 14.0
						m.ground = false
			if m.ground or (m.vel.y > 0.0 and m.kind != 3):
				m.vel.y = 0.0
		m.pos = p
		if m.pos.y < -5.0:
			m.pos.y = SY
		m.squash = lerpf(m.squash, 1.0, minf(1.0, dt * 8.0))
		var grow := 1.0
		if m.fuse >= 0.0:
			m.fuse = maxf(m.fuse - dt, 0.0)
			grow = 1.0 + (0.9 - m.fuse) * 0.6
		m.node.position = m.pos
		m.node.rotation.y = atan2(-dir.x, -dir.z)
		m.node.scale = Vector3(m.size / sqrt(m.squash), m.size * m.squash, m.size / sqrt(m.squash)) * grow
		if awake:
			m.walk += dt * (Vector2(m.vel.x, m.vel.z).length() * 2.5 + 1.5)
		var sw := sin(m.walk) * 0.7
		for i in 2:
			var sgn := 1.0 if i == 0 else -1.0
			m.legs[i].rotation.x = sw * sgn
			m.arms[i].rotation.x = 1.35 + sw * 0.25 * sgn
			if m.kind == 3:
				m.arms[i].rotation = Vector3(0, 0, sgn * (1.3 + sw * 0.3))
		m.flash = maxf(m.flash - dt, 0.0)
		if m.flash > 0.0 or (m.fuse >= 0.0 and fmod(m.fuse, 0.2) > 0.1):
			m.mat.albedo_color = Color.WHITE
		else:
			m.mat.albedo_color = m.base if awake else m.base.lerp(Color(0.8, 0.95, 1.0), 0.75)
		var close := dist < m.size * 0.5 + 0.55 and absf(height) < maxf(m.size, 1.6)
		if m.kind == 5:
			# Exploders swell up next to the player and burst.
			if m.fuse < 0.0 and awake and dist < 2.4 and absf(height) < 2.5:
				m.fuse = 0.9
				_play("fuse")
			elif m.fuse == 0.0:
				var c: Vector3 = m.pos + Vector3(0, 0.4, 0)
				_kill_mob(m)
				_burst(c, Color(1.0, 0.6, 0.1), 18)
				_play("boom")
				shake = 0.8
				if (pos - c).length() < 3.4:
					_hurt_player(3, dir)
				if wave == 0:
					return
		elif close and m.kind == 10:
			_kill_mob(m)
		elif close and awake:
			_hurt_player(m.hurts, dir)
			if wave == 0:
				return


func _bit_mat(c: Color) -> StandardMaterial3D:
	var key := c.to_rgba32()
	if not bit_mats.has(key):
		bit_mats[key] = _unshaded(c)
	return bit_mats[key]


func _burst(at: Vector3, c: Color, n: int) -> void:
	for i in n:
		if bits.size() > 260:
			var old: Bit = bits.pop_front()
			old.node.queue_free()
		var b := Bit.new()
		b.node = MeshInstance3D.new()
		b.node.mesh = bit_mesh
		b.node.material_override = _bit_mat(c)
		b.node.position = at + Vector3(rng.randf_range(-0.3, 0.3), rng.randf_range(-0.3, 0.3), rng.randf_range(-0.3, 0.3))
		b.vel = Vector3(rng.randf_range(-3, 3), rng.randf_range(2, 7), rng.randf_range(-3, 3))
		b.life = rng.randf_range(0.4, 0.8)
		add_child(b.node)
		bits.append(b)


func _update_bits(dt: float) -> void:
	var i := bits.size() - 1
	while i >= 0:
		var b := bits[i]
		b.life -= dt
		b.vel.y -= 18.0 * dt
		b.node.position += b.vel * dt
		b.node.scale = Vector3.ONE * clampf(b.life * 2.5, 0.05, 1.0)
		if b.life <= 0.0:
			b.node.queue_free()
			bits.remove_at(i)
		i -= 1


# ------------------------------------------------------------------- goals ----

func _own(it: int) -> bool:
	return not PRICES.has(it) or owned.has(it)


func _stat(key: String, n: int = 1) -> void:
	stats[key] = int(stats.get(key, 0)) + n


func _gain(n: int) -> void:
	coins += n
	_play("coin")


## A point just above the ground at this spot.
func _on_ground(wx: float, wz: float) -> Vector3:
	var x := clampi(floori(wx), 3, SX - 4)
	var z := clampi(floori(wz), 3, SZ - 4)
	return Vector3(x + 0.5, colmax[z * SX + x] + 1.5, z + 0.5)


## Whether the "down" button has a use: flying on foot, or riding something that flies.
func _can_dive() -> bool:
	return flying or (riding != null and (riding.kind == 1 or riding.kind == 3))


func _stars_here() -> int:
	return star_got.count(true)


## The current mission: [text, counter, target, reward]. After the list, every world has its king.
func _mission() -> Array:
	if mission < MISSIONS.size():
		return MISSIONS[mission]
	return ["מצאו 5 כוכבים ונצחו את המלך של עולם %d" % world_no, "kings", world_no, 200]


## Where the arrow points: the open gate, or else the nearest star not yet found.
func _vaults_got() -> int:
	var n := 0
	for v: Dictionary in vaults:
		if v["got"]:
			n += 1
	return n


## The X of the nearest treasure not yet taken.
func _treasure_pos() -> Vector3:
	var best := Vector3.INF
	for v: Dictionary in vaults:
		var mark: Vector3 = v["mark"]
		if not v["got"] and (best == Vector3.INF or pos.distance_to(mark) < pos.distance_to(best)):
			best = mark
	return best


## Ore in the rock, and three buried mazes of ancient stone, each with a chest at its far end
## and a red X on the ground above its way in.
func _place_underground(hs: PackedInt32Array) -> void:
	for i in 3200:
		var x := rng.randi_range(2, SX - 4)
		var z := rng.randi_range(2, SZ - 3)
		var h := hs[z * SX + x]
		if h < 9:
			continue
		var y := rng.randi_range(2, h - 5)
		var id := ORE_GEM if y < 10 and rng.randf() < 0.4 else ORE_GOLD
		for spot: Vector3i in [Vector3i(x, y, z), Vector3i(x, y + 1, z), Vector3i(x + 1, y, z)]:
			var oi := (spot.y * SZ + spot.z) * SX + spot.x
			if blocks[oi] == STONE and rng.randf() < 0.75:
				blocks[oi] = id
	vaults.clear()
	const W := 7
	const SPAN := 22
	for k in 3:
		var ox := 8
		var oz := 8
		for attempt in 120:
			var a := k * TAU / 3.0 + 0.6 + rng.randf_range(-0.5, 0.5)
			var dist := rng.randf_range(26.0, 70.0)
			ox = clampi(SX / 2 + roundi(cos(a) * dist) - SPAN / 2, 5, SX - SPAN - 5)
			oz = clampi(SZ / 2 + roundi(sin(a) * dist) - SPAN / 2, 5, SZ - SPAN - 5)
			if hs[(oz + 1) * SX + ox + 1] > SEA + 1:
				break
		for y in range(1, 7):
			for z in range(oz, oz + SPAN):
				for x in range(ox, ox + SPAN):
					blocks[(y * SZ + z) * SX + x] = ANCIENT
		# The maze: a random walk that visits every cell once, opening the wall behind it.
		var seen := PackedByteArray()
		seen.resize(W * W)
		var far := PackedInt32Array()
		far.resize(W * W)
		var stack: Array[int] = [0]
		seen[0] = 1
		while not stack.is_empty():
			var c: int = stack.back()
			var cx := c % W
			var cz := c / W
			var opts: Array[Vector2i] = []
			for step: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
				var nx := cx + step.x
				var nz := cz + step.y
				if nx >= 0 and nz >= 0 and nx < W and nz < W and seen[nz * W + nx] == 0:
					opts.append(Vector2i(nx, nz))
			if opts.is_empty():
				stack.pop_back()
				continue
			var to: Vector2i = opts[rng.randi() % opts.size()]
			seen[to.y * W + to.x] = 1
			far[to.y * W + to.x] = far[c] + 1
			stack.append(to.y * W + to.x)
			for y in range(3, 6):
				for z in range(oz + 1 + mini(cz, to.y) * 3, oz + 3 + maxi(cz, to.y) * 3):
					for x in range(ox + 1 + mini(cx, to.x) * 3, ox + 3 + maxi(cx, to.x) * 3):
						blocks[(y * SZ + z) * SX + x] = AIR
		var end := 0
		var deep: Array = []
		for c in W * W:
			if far[c] > far[end]:
				end = c
		for c in W * W:
			if far[c] > far[end] / 2 and c != end and deep.size() < 3 and rng.randf() < 0.2:
				deep.append(Vector3(ox + 2.0 + (c % W) * 3, 3.2, oz + 2.0 + (c / W) * 3))
		var chest := Vector3i(ox + 1 + (end % W) * 3, 3, oz + 1 + (end / W) * 3)
		blocks[(chest.y * SZ + chest.z) * SX + chest.x] = CHEST
		# The way in: plain rock in the roof over the first cell, and a red X on the ground above.
		var top := hs[(oz + 1) * SX + ox + 1]
		for z in [oz + 1, oz + 2]:
			for x in [ox + 1, ox + 2]:
				blocks[(6 * SZ + z) * SX + x] = STONE
		for o in range(-2, 3):
			for flip: int in [1, -1]:
				var mx := ox + 1 + o
				var mz := oz + 1 + o * flip
				blocks[(hs[mz * SX + mx] * SZ + mz) * SX + mx] = RED
		vaults.append({
			"chest": Vector3(chest) + Vector3.ONE * 0.5, "mark": Vector3(ox + 1.5, top + 1.0, oz + 1.5),
			"got": false, "woke": false, "guards": deep, "ox": ox, "oz": oz,
		})


func _goal_pos() -> Vector3:
	if portal_pos != Vector3.INF:
		return portal_pos
	var best := Vector3.INF
	for i in star_pos.size():
		if not star_got[i] and (best == Vector3.INF or pos.distance_to(star_pos[i]) < pos.distance_to(best)):
			best = star_pos[i]
	return best


## Five star pedestals far from the middle and coins scattered over the land, written into the world.
func _place_goals() -> void:
	star_pos.clear()
	star_got.clear()
	star_guard.clear()
	coin_pos.clear()
	for k in 5:
		var x := SX / 2
		var z := SZ / 2
		for attempt in 60:
			var a := k * TAU / 5.0 + rng.randf_range(-0.45, 0.45)
			var dist := rng.randf_range(52.0, 80.0)
			x = clampi(SX / 2 + roundi(cos(a) * dist), 6, SX - 7)
			z = clampi(SZ / 2 + roundi(sin(a) * dist), 6, SZ - 7)
			var top := blocks[(colmax[z * SX + x] * SZ + z) * SX + x]
			if top != WATER and top != ICE and top != LEAVES and top != MAGMA and colmax[z * SX + x] < SY - 14:
				break
		var t := colmax[z * SX + x] + 2
		blocks[((t - 1) * SZ + z) * SX + x] = SBRICK
		for lz in range(-1, 2):
			for lx in range(-1, 2):
				blocks[(t * SZ + z + lz) * SX + x + lx] = GOLD if lx == 0 and lz == 0 else SBRICK
				colmax[(z + lz) * SX + x + lx] = maxi(colmax[(z + lz) * SX + x + lx], t)
		star_pos.append(Vector3(x + 0.5, t + 2.4, z + 0.5))
		star_got.append(false)
		star_guard.append(false)
	for i in 400:
		if coin_pos.size() >= 90:
			break
		var x := rng.randi_range(5, SX - 6)
		var z := rng.randi_range(5, SZ - 6)
		var y := colmax[z * SX + x]
		var top := blocks[(y * SZ + z) * SX + x]
		if top == WATER or top == MAGMA or Vector2(x - SX / 2, z - SZ / 2).length() < 8.0:
			continue
		coin_pos.append(Vector3(x + 0.5, y + 1.8, z + 0.5))


func _pick_box(size: Vector3, at: Vector3, color: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	mi.material_override = _unshaded(color) if color.a < 1.0 else _bit_mat(color)
	mi.position = at
	add_child(mi)
	return mi


func _build_pickups() -> void:
	for n: Node in coin_nodes + star_nodes + vault_nodes:
		if n != null:
			n.queue_free()
	coin_nodes.clear()
	star_nodes.clear()
	vault_nodes.clear()
	for v: Dictionary in vaults:
		var mark: Vector3 = v["mark"]
		vault_nodes.append(null if v["got"] else _pick_box(Vector3(0.45, 44.0, 0.45), mark + Vector3(0, 22, 0), Color(1.0, 0.3, 0.25, 0.35)))
	for c: Vector3 in coin_pos:
		coin_nodes.append(_pick_box(Vector3(0.55, 0.55, 0.12), c, Color(1.0, 0.85, 0.2)))
	for i in star_pos.size():
		if star_got[i]:
			star_nodes.append(null)
			continue
		var s := _pick_box(Vector3(0.9, 0.9, 0.9), star_pos[i], Color(1.0, 0.9, 0.3))
		s.rotation = Vector3(0.6, 0.0, 0.8)
		var beam := _pick_box(Vector3(0.5, 90.0, 0.5), Vector3(0, 46, 0), Color(1.0, 0.9, 0.3, 0.3))
		beam.reparent(s, false)
		beam.top_level = true
		beam.position = star_pos[i] + Vector3(0, 46, 0)
		star_nodes.append(s)
	_build_portal()


func _build_portal() -> void:
	if portal_node != null:
		portal_node.queue_free()
		portal_node = null
	if portal_pos == Vector3.INF:
		return
	portal_node = Node3D.new()
	portal_node.position = portal_pos
	add_child(portal_node)
	for part: Array in [[Vector3(0.5, 4.0, 0.5), Vector3(-1.5, 2.0, 0)], [Vector3(0.5, 4.0, 0.5), Vector3(1.5, 2.0, 0)], [Vector3(3.5, 0.5, 0.5), Vector3(0, 4.2, 0)]]:
		var f := _pick_box(part[0], part[1], Color(0.45, 0.2, 0.8))
		f.reparent(portal_node, false)
	var glow := _pick_box(Vector3(2.5, 3.9, 0.15), Vector3(0, 2.0, 0), Color(0.8, 0.5, 1.0, 0.6))
	glow.reparent(portal_node, false)
	var beam := _pick_box(Vector3(0.6, 90.0, 0.6), Vector3(0, 50, 0), Color(0.8, 0.5, 1.0, 0.3))
	beam.reparent(portal_node, false)


func _king_down(at: Vector3) -> void:
	_stat("kings")
	_gain(150)
	fireworks = 7.0
	hp = max_hp
	var x := clampi(floori(at.x), 4, SX - 5)
	var z := clampi(floori(at.z), 4, SZ - 5)
	portal_pos = Vector3(x + 0.5, colmax[z * SX + x] + 1.0, z + 0.5)
	_build_portal()
	for m in mobs.duplicate():
		_kill_mob(m)
	_announce("ניצחתם את המלך! שער לעולם חדש נפתח")
	_play("win")
	save_t = 1.0


func _update_goals(dt: float) -> void:
	var reach := 2.6 if riding != null else 1.7
	var i := coin_pos.size() - 1
	while i >= 0:
		var c: Vector3 = coin_pos[i]
		if absf(c.x - pos.x) < 40.0 and absf(c.z - pos.z) < 40.0:
			coin_nodes[i].rotation.y += dt * 3.0
			if (c - pos - Vector3(0, 0.9, 0)).length() < reach:
				coin_nodes[i].queue_free()
				coin_nodes.remove_at(i)
				coin_pos.remove_at(i)
				_stat("coins")
				_gain(5)
				_burst(c, Color(1.0, 0.85, 0.2), 6)
				save_t = 3.0
		i -= 1
	for k in star_pos.size():
		if star_got[k]:
			continue
		var sp: Vector3 = star_pos[k]
		star_nodes[k].rotation.y += dt * 2.0
		var d := (sp - pos - Vector3(0, 0.9, 0)).length()
		if d < 16.0 and not star_guard[k] and mobs_on:
			# Each star has guards, and later stars have more of them.
			star_guard[k] = true
			var n := _stars_here()
			var pool := [0, 1, 3, 4, 6, 7]
			for j in 3 + n:
				var a := rng.randf() * TAU
				_spawn_mob(pool[rng.randi() % mini(2 + n, pool.size())], _on_ground(sp.x + cos(a) * 5.0, sp.z + sin(a) * 5.0))
			_announce("שומרי הכוכב!")
			_play("wave")
		if d < reach + 0.4:
			star_got[k] = true
			star_nodes[k].queue_free()
			star_nodes[k] = null
			_stat("stars")
			_earn(5)
			_gain(25)
			hp = max_hp
			_burst(sp, Color(1.0, 0.9, 0.3), 30)
			_play("win")
			_announce("כוכב %d מתוך 5!" % _stars_here())
			if _stars_here() >= 5:
				king_t = 4.0
				toast = "כל הכוכבים אצלכם. מלך המפלצות בדרך!"
				toast_t = 5.0
			save_t = 1.0
	for vi in vaults.size():
		var v: Dictionary = vaults[vi]
		if v["got"]:
			continue
		var inside: bool = pos.y < 7.0 and pos.x > v["ox"] and pos.x < v["ox"] + 22 and pos.z > v["oz"] and pos.z < v["oz"] + 22
		if inside and not v["woke"]:
			v["woke"] = true
			_announce("מבוך האוצר!")
			toast = "הקירות העתיקים לא נשברים. מצאו את הדרך לתיבה!"
			toast_t = 5.0
			_play("wave")
			if mobs_on:
				for gp: Vector3 in v["guards"]:
					_spawn_mob(0 if rng.randf() < 0.6 else 1, gp)
		var chest: Vector3 = v["chest"]
		if (chest - pos - Vector3(0, 0.6, 0)).length() < 1.45:
			v["got"] = true
			_setb(floori(chest.x), floori(chest.y), floori(chest.z), AIR, false)
			if vault_nodes[vi] != null:
				vault_nodes[vi].queue_free()
				vault_nodes[vi] = null
			_stat("treasure")
			_earn(5)
			var prize := 60 * world_no
			_gain(prize)
			_burst(chest, Color(1.0, 0.85, 0.2), 40)
			_play("win")
			fireworks = 3.0
			hp = max_hp
			# With luck the chest also holds something from the shop.
			var gifts: Array = []
			for it: int in PRICES:
				if not owned.has(it):
					gifts.append(it)
			if gifts.is_empty():
				_announce("אוצר!  +%d מטבעות" % prize)
			else:
				var gift: int = gifts[rng.randi() % gifts.size()]
				owned[gift] = true
				_announce("אוצר!  +%d מטבעות" % prize)
				toast = "בתיבה היה גם: %s" % SHORT.get(gift, NAMES[gift])
				toast_t = 6.0
			# Back up to the X on the ground.
			riding = null
			pos = v["mark"]
			vel = Vector3.ZERO
			save_t = 1.0
	if portal_node != null:
		portal_node.rotation.y += dt * 0.6
		if (portal_pos - pos).length() < 2.2:
			riding = null
			world_no += 1
			_stat("worlds")
			_new_world()
			return
	if fireworks > 0.0:
		fireworks -= dt
		if rng.randf() < dt * 6.0:
			var a := rng.randf() * TAU
			_burst(pos + Vector3(cos(a) * 7.0, rng.randf_range(4, 9), sin(a) * 7.0), Color.from_hsv(rng.randf(), 0.8, 1.0), 14)
	var ms := _mission()
	if float(stats.get(ms[1], 0)) >= ms[2]:
		mission += 1
		coins += int(ms[3])
		_earn(2)
		_play("win")
		_announce("משימה הושלמה!  +%d מטבעות" % ms[3])
		toast = "המשימה הבאה: %s" % _mission()[0]
		toast_t = 5.0
		save_t = 2.0


# --------------------------------------------------------------------- fun ----

## Something a beaten monster leaves behind: 0 a heart, 1 super speed, 2 super strength.
func _drop(at: Vector3, kind: int) -> void:
	var node := _pick_box(Vector3(0.5, 0.5, 0.5), at, [Color(0.95, 0.15, 0.2), Color(0.4, 0.95, 1.0), Color(0.8, 0.45, 1.0)][kind])
	node.rotation = Vector3(0.6, 0, 0.6)
	drops.append([node, kind, 20.0])


func _build_pet() -> void:
	pet = Node3D.new()
	add_child(pet)
	var metal := Color(0.75, 0.8, 0.9)
	var dark := Color(0.45, 0.5, 0.6)
	_limb(pet, Vector3(0, 0.42, 0), Vector3(0.32, 0.3, 0.62), Vector3.ZERO, metal)
	_limb(pet, Vector3(0, 0.62, -0.4), Vector3(0.3, 0.28, 0.3), Vector3.ZERO, metal)
	_limb(pet, Vector3(0, 0.56, -0.58), Vector3(0.16, 0.12, 0.1), Vector3.ZERO, dark)
	_limb(pet, Vector3(0, 0.55, 0.36), Vector3(0.06, 0.06, 0.3), Vector3(0, 0.1, 0.1), dark).rotation.x = 0.8
	_limb(pet, Vector3(0, 0.82, -0.4), Vector3(0.03, 0.2, 0.03), Vector3.ZERO, Color(1.0, 0.85, 0.2))
	for side in [-1.0, 1.0]:
		_limb(pet, Vector3(side * 0.13, 0.8, -0.34), Vector3(0.08, 0.14, 0.08), Vector3.ZERO, dark)
		_limb(pet, Vector3(side * 0.08, 0.65, -0.555), Vector3(0.07, 0.07, 0.02), Vector3.ZERO, Color(0.2, 0.9, 1.0))
		for fz in [-0.22, 0.22]:
			pet_legs.append(_limb(pet, Vector3(side * 0.11, 0.28, fz), Vector3(0.09, 0.28, 0.09), Vector3(0, -0.14, 0), dark))
	pet_pos = pos + Vector3(1.0, 0.5, 0)


func _update_fun(dt: float) -> void:
	if hook_line == null:
		hook_line = _pick_box(Vector3(0.05, 0.05, 1.0), Vector3.ZERO, Color(0.85, 0.88, 0.95))
	hook_line.visible = hook_t > 0.0
	if hook_t > 0.0:
		var a := pos + Vector3(0, 1.1, 0)
		var rope := hook_to - a
		if rope.length() > 0.2:
			hook_line.look_at_from_position(a + rope * 0.5, hook_to, Vector3.RIGHT if absf(rope.normalized().y) > 0.98 else Vector3.UP)
			hook_line.scale = Vector3(1, 1, rope.length())
	speed_t = maxf(speed_t - dt, 0.0)
	power_t = maxf(power_t - dt, 0.0)
	# What monsters dropped.
	var reach := 2.6 if riding != null else 1.7
	var i := drops.size() - 1
	while i >= 0:
		var dr: Array = drops[i]
		var node: Node3D = dr[0]
		dr[2] -= dt
		node.rotation.y += dt * 3.0
		node.position.y += sin(dr[2] * 4.0) * dt * 0.3
		if (node.position - pos - Vector3(0, 0.9, 0)).length() < reach:
			if dr[1] == 0:
				hp = mini(hp + 3, max_hp)
				_say("לב! +3")
			elif dr[1] == 1:
				speed_t = 14.0
				_say("מהירות על!")
			else:
				power_t = 14.0
				_say("כוח על! מכה אחת שווה שלוש")
			_burst(node.position, Color(1, 1, 1), 8)
			_play("coin")
			dr[2] = 0.0
		if dr[2] <= 0.0:
			node.queue_free()
			drops.remove_at(i)
		i -= 1
	# Fireworks: the block waits a moment, flies up, and bursts.
	i = rockets.size() - 1
	while i >= 0:
		var rk: Array = rockets[i]
		rk[1] -= dt
		if rk[3] == null:
			if rk[1] <= 0.0:
				var c: Vector3i = rk[2]
				if _blk(c.x, c.y, c.z) != FIREWORK:
					rockets.remove_at(i)
					i -= 1
					continue
				_setb(c.x, c.y, c.z, AIR, false)
				rk[3] = _pick_box(Vector3(0.25, 0.6, 0.25), rk[0], Color(0.95, 0.25, 0.3))
				rk[1] = 1.1
				_play("throw")
		else:
			var fly: Node3D = rk[3]
			fly.position.y += dt * 20.0
			if rng.randf() < dt * 30.0:
				_burst(fly.position - Vector3(0, 0.4, 0), Color(1.0, 0.8, 0.3), 1)
			if rk[1] <= 0.0:
				for n in 3:
					var at := fly.position + Vector3(rng.randf_range(-2, 2), rng.randf_range(-1, 2), rng.randf_range(-2, 2))
					_burst(at, Color.from_hsv(rng.randf(), 0.85, 1.0), 26)
				_play("pop")
				_play("boom")
				fly.queue_free()
				rockets.remove_at(i)
		i -= 1
	# The robot dog.
	if not owned.has(PET):
		return
	if pet == null:
		_build_pet()
	pet_bite = maxf(pet_bite - dt, 0.0)
	var right := Vector3(cos(yaw), 0, -sin(yaw))
	var target := pos + right * 1.3
	var prey: Mob = null
	var near := 9.0
	for m in mobs:
		if m.pos.distance_to(pos) < near:
			near = m.pos.distance_to(pos)
			prey = m
	if prey != null:
		target = prey.pos
	if pet_pos.distance_to(pos) > 24.0 or pet_pos.y < -3.0 or _blocked(pet_pos, 0.25, 0.6):
		pet_pos = pos + Vector3(0, 0.3, 0)
		pet_vy = 0.0
	var to := target - pet_pos
	to.y = 0.0
	var dist := to.length()
	var step := Vector3.ZERO
	if dist > (0.9 if prey == null else 0.6):
		step = to / dist * minf(8.5, dist * 6.0) * dt
		pet.rotation.y = atan2(-to.x, -to.z)
		pet_walk += dt * 16.0
	pet_vy = maxf(pet_vy - GRAVITY * dt, -30.0)
	var p := pet_pos
	var stuck := false
	p.x += step.x
	if _blocked(p, 0.25, 0.6):
		p.x = pet_pos.x
		stuck = true
	p.z += step.z
	if _blocked(p, 0.25, 0.6):
		p.z = pet_pos.z
		stuck = true
	var oy := p.y
	p.y += pet_vy * dt
	if _blocked(p, 0.25, 0.6):
		p.y = oy
		if pet_vy < 0.0 and stuck:
			pet_vy = 9.0
		else:
			pet_vy = 0.0
	pet_pos = p
	pet.position = pet_pos
	for l in 4:
		pet_legs[l].rotation.x = sin(pet_walk + (PI if l % 3 == 0 else 0.0)) * 0.7 if step != Vector3.ZERO else 0.0
	if prey != null and dist < 1.2 + prey.size * 0.5 and absf(prey.pos.y - pet_pos.y) < 2.5 and pet_bite <= 0.0:
		pet_bite = 0.7
		_hurt_mob(prey, 1, to.normalized() * 3.0 + Vector3(0, 4, 0))


# -------------------------------------------------------------------- loop ----

func _captured() -> bool:
	return Input.mouse_mode == Input.MOUSE_MODE_CAPTURED


func _process(delta: float) -> void:
	var dt := minf(delta, 0.05)
	if state == State.LOADING:
		_loading_step()
		hud.queue_redraw()
		return
	if not touch_mode:
		menu = not _captured() and not palette_open
	var active := not menu and not palette_open
	_update_player(dt, active)
	if active:
		cool = maxf(cool - dt, 0.0)
		if touch_mode:
			hint_t = maxf(hint_t - dt, 0.0)
			hold_t -= dt
			if act_touch != NO_TOUCH and hold_t <= 0.0:
				hold_t = 0.22
				_touch_use(cam.position, _aim())
		else:
			hold_t -= dt
			var l := Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
			var r := Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT)
			# Space pressed twice (or X) uses what is held, like a left click, and aims a weapon at the nearest monster ahead.
			if not Input.is_physical_key_pressed(KEY_SPACE):
				space_fire = false
			var key := space_fire or Input.is_physical_key_pressed(KEY_X)
			if (l or r or key) and hold_t <= 0.0:
				hold_t = 0.2
				if key and not l and not r:
					_touch_use(cam.position, _aim())
				else:
					_act(cam.position, _aim(), not l)
		_update_mobs(dt)
		_update_shots(dt)
		_update_fuses(dt)
		_update_stamp()
		_update_goals(dt)
		_update_fun(dt)
	_update_bits(dt)

	outline.visible = false
	if not touch_mode and active and (hotbar[sel] < 200 or hotbar[sel] == W_PICK):
		var hit := _raycast(cam.position + _aim() * cam_back, _aim(), REACH)
		if not hit.is_empty():
			outline.visible = true
			outline.position = Vector3(hit[0])

	var n := 0
	for ci: int in dirty.keys():
		_mesh_chunk(ci)
		dirty.erase(ci)
		n += 1
		if n >= 4:
			break
	sun.position = cam.position + Vector3(0.42, 0.72, -0.55).normalized() * 420.0
	if active:
		_update_day(dt)
	for c in clouds:
		c.position.x += dt * 1.5
		if c.position.x > 240.0:
			c.position.x = -140.0
	toast_t = maxf(toast_t - dt, 0.0)
	big_t = maxf(big_t - dt, 0.0)
	confirm_new = maxf(confirm_new - dt, 0.0)
	if save_t > 0.0:
		save_t -= dt
		if save_t <= 0.0:
			_save()
	hud.queue_redraw()


func _loading_step() -> void:
	if load_step == 0:
		load_step = 1
		return
	if load_step == 1:
		loaded_save = _load()
		if not loaded_save:
			_generate()
			_respawn()
		load_step = 2
		return
	var ci := load_step - 2
	for k in 3:
		if ci < NCX * NCZ:
			_mesh_chunk(ci)
			ci += 1
	load_step = ci + 2
	load_progress = float(ci) / (NCX * NCZ)
	if ci >= NCX * NCZ:
		dirty.clear()
		_build_pickups()
		state = State.PLAY
		_update_player(0.0, false)


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_WM_CLOSE_REQUEST:
		if state == State.PLAY and save_t > 0.0:
			save_t = 0.0
			_save()


# ------------------------------------------------------------------- input ----

## The wheel (or two fingers on a trackpad) moves one slot at a time and stops at the ends:
## a trackpad sends a burst of these, which used to throw the choice from slot 1 round to 9.
func _wheel(step: int) -> void:
	var now := Time.get_ticks_msec()
	if now - wheel_ms < 160:
		return
	wheel_ms = now
	var to := clampi(sel + step, 0, 8)
	if to != sel:
		_select(to)


func _select(i: int) -> void:
	sel = posmod(i, 9)
	_say(NAMES[hotbar[sel]])
	_play("click")


func _open_palette(open: bool) -> void:
	palette_open = open
	confirm_new = 0.0
	if not touch_mode:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if open else Input.MOUSE_MODE_CAPTURED
		lock_ms = Time.get_ticks_msec()
	if not open and save_t <= 0.0:
		save_t = 0.5


func _ui(h: String, touch: int) -> void:
	if h.begins_with("slot:"):
		_select(int(h.substr(5)))
	elif h.begins_with("pal:"):
		var want: int = PALETTE[int(h.substr(4))]
		if not _own(want):
			var price: int = PRICES[want]
			if coins < price:
				_say("חסרים עוד %d מטבעות" % (price - coins))
				_play("undo")
				return
			coins -= price
			owned[want] = true
			_stat("bought")
			_play("win")
		if want == PET:
			# Not something to hold: the dog simply comes along from now on.
			_say("הכלב הרובוט איתכם!")
			_play("click")
			_open_palette(false)
			return
		hotbar[sel] = want
		_say(NAMES[hotbar[sel]])
		_play("click")
		_open_palette(false)
	else:
		match h:
			"plus":
				_open_palette(true)
				_play("click")
			"close":
				_open_palette(false)
			"mode":
				var pick := hotbar.find(W_PICK)
				if hotbar[sel] != W_PICK and pick >= 0:
					last_sel = sel
					_select(pick)
				elif hotbar[sel] == W_PICK:
					_select(last_sel)
			"fly":
				_toggle_fly()
			"undo":
				_undo()
			"view":
				third = not third
				_play("click")
			"act":
				act_touch = touch
				hold_t = 0.3
				_touch_use(cam.position, _aim())
			"ride":
				_toggle_ride()
			"jump":
				jump_touch = touch
			"down":
				down_touch = touch
			"day":
				# Skips ahead to the other half of the day.
				day_t = 0.0 if night else 0.66
				_play("click")
			"mobs":
				mobs_on = not mobs_on
				_clear_mobs()
				hp = max_hp
				wave = 0
				wave_t = 6.0
				_play("click")
			"new":
				if confirm_new > 0.0:
					_new_world()
				else:
					confirm_new = 3.0
					_play("click")


func _toggle_fly() -> void:
	if riding != null:
		return
	flying = not flying
	vel.y = 0.0
	_say("עפים! רווח – למעלה, Shift – למטה" if flying and not touch_mode else ("עפים!" if flying else "הולכים"))
	_play("click")


func _new_world() -> void:
	_clear_mobs()
	for dr: Array in drops:
		dr[0].queue_free()
	drops.clear()
	for rk: Array in rockets:
		if rk[3] != null:
			rk[3].queue_free()
	rockets.clear()
	riding = null
	for v in vehicles:
		v.node.queue_free()
	vehicles.clear()
	for f in fuses:
		f.node.queue_free()
	fuses.clear()
	stamp_q.clear()
	undo_stack.clear()
	rec = PackedInt32Array()
	portal_pos = Vector3.INF
	king_t = 4.0
	_generate()
	_build_pickups()
	_apply_time()
	for ci in NCX * NCZ:
		dirty[ci] = true
	hp = max_hp
	wave = 0
	wave_t = 10.0
	flying = false
	_respawn()
	_open_palette(false)
	save_t = 1.0
	_announce("עולם %d: %s" % [world_no, WORLD_NAMES[(world_no - 1) % 4]])


func _input(e: InputEvent) -> void:
	if state == State.LOADING:
		return
	if e is InputEventScreenTouch:
		touch_mode = true
		last_touch_ms = Time.get_ticks_msec()
		if e.pressed:
			_touch_down(e.index, e.position)
		else:
			_touch_up(e.index, e.position)
	elif e is InputEventScreenDrag:
		if e.index == stick_id:
			stick_v = ((e.position - stick_o) / 100.0).limit_length(1.0)
		elif e.index == look_id:
			_look(e.relative * 0.0055)
	elif e is InputEventMouseMotion:
		# The first movement after the mouse is caught can report a huge jump: skip it.
		if _captured() and Time.get_ticks_msec() - lock_ms > 250:
			_look(e.relative.limit_length(160.0) * 0.0026)
	elif e is InputEventMouseButton:
		if Time.get_ticks_msec() - last_touch_ms < 1000:
			return
		touch_mode = false
		if not e.pressed:
			return
		if palette_open:
			if e.button_index == MOUSE_BUTTON_LEFT:
				_ui(hud.hit(e.position), NO_TOUCH)
		elif not _captured():
			if e.button_index == MOUSE_BUTTON_LEFT:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
				lock_ms = Time.get_ticks_msec()
				hold_t = 0.4
		elif e.button_index == MOUSE_BUTTON_LEFT or e.button_index == MOUSE_BUTTON_RIGHT:
			hold_t = 0.3
			_act(cam.position, _aim(), e.button_index == MOUSE_BUTTON_RIGHT)
		elif e.button_index == MOUSE_BUTTON_MIDDLE:
			var hit := _raycast(cam.position, _aim(), REACH)
			if not hit.is_empty():
				var b: Vector3i = hit[0]
				var id := _blk(b.x, b.y, b.z)
				if id != BEDROCK and (id <= CACTUS or id >= CANNON) and _own(id):
					hotbar[sel] = id
					_say(NAMES[id])
		elif e.button_index == MOUSE_BUTTON_WHEEL_UP:
			_wheel(-1)
		elif e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_wheel(1)
	elif e is InputEventKey and e.pressed and not e.echo:
		var k: int = e.physical_keycode
		if k >= KEY_1 and k <= KEY_9:
			_select(k - KEY_1)
		elif k == KEY_E:
			_open_palette(not palette_open)
		elif k == KEY_ESCAPE and palette_open:
			_open_palette(false)
		elif k == KEY_R:
			_toggle_ride()
		elif k == KEY_F and riding == null:
			_toggle_fly()
		elif k == KEY_V:
			third = not third
			_play("click")
		elif k == KEY_Z:
			_undo()
		elif k == KEY_SPACE:
			var now := Time.get_ticks_msec() / 1000.0
			if now - last_space < 0.35:
				# Two quick presses fire (and keep firing while the second is held).
				space_fire = true
				hold_t = 0.2
				_touch_use(cam.position, _aim())
				last_space = -10.0
			else:
				last_space = now


func _look(rel: Vector2) -> void:
	if riding != null:
		return
	yaw -= rel.x
	pitch = clampf(pitch - rel.y, -1.5, 1.5)


func _touch_down(i: int, p: Vector2) -> void:
	if menu:
		menu = false
		return
	var h := hud.hit(p)
	if h != "":
		_ui(h, i)
		return
	if stick_id == NO_TOUCH and p.x < hud.size.x * 0.4 and p.y > hud.size.y * 0.3:
		stick_id = i
		stick_o = hud.stick_c()
		stick_v = ((p - stick_o) / 100.0).limit_length(1.0)
	elif look_id == NO_TOUCH:
		look_id = i
	taps[i] = [p, Time.get_ticks_msec()]


## On a touch screen a weapon aims itself at the nearest monster roughly ahead.
func _touch_use(o: Vector3, d: Vector3) -> void:
	var it := hotbar[sel]
	if it >= 200 and it < 300 and it != W_PICK and it != W_HOOK and it != W_PAINT:
		var best := 28.0
		for m in mobs:
			var to: Vector3 = m.pos + Vector3(0, m.size * 0.5, 0) - o
			if to.length() < best and d.dot(to.normalized()) > 0.6:
				best = to.length()
				d = (to + Vector3(0, best * 0.05 if it == W_BOMB else 0.0, 0)).normalized()
	_act(o, d, false)


func _touch_up(i: int, p: Vector2) -> void:
	if i == jump_touch:
		jump_touch = NO_TOUCH
	if i == act_touch:
		act_touch = NO_TOUCH
	if i == down_touch:
		down_touch = NO_TOUCH
	if i == stick_id:
		stick_id = NO_TOUCH
		stick_v = Vector2.ZERO
	if i == look_id:
		look_id = NO_TOUCH
	if taps.has(i):
		var t: Array = taps[i]
		taps.erase(i)
		var from: Vector2 = t[0]
		if Time.get_ticks_msec() - int(t[1]) < 320 and from.distance_to(p) < 22.0 and not palette_open:
			# The ray through the touched point, worked out from the screen's own proportions:
			# the camera's helpers count in window pixels, which the stretched screen does not use.
			var k := tan(deg_to_rad(cam.fov) * 0.5)
			var n := (p / hud.size) * 2.0 - Vector2.ONE
			var dir := cam.global_transform.basis * Vector3(n.x * k * hud.size.x / hud.size.y, -n.y * k, -1.0)
			_touch_use(cam.position, dir.normalized())


# -------------------------------------------------------------------- save ----

func _save() -> void:
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f == null:
		return
	f.store_var({
		"v": 1, "blocks": blocks.compress(FileAccess.COMPRESSION_ZSTD), "pos": pos, "spawn": spawn,
		"yaw": yaw, "pitch": pitch, "hotbar": hotbar, "sel": sel, "night": night,
		"mobs_on": mobs_on, "kills": kills, "level": level, "xp": xp, "flying": flying, "third": third,
		"world_no": world_no, "coins": coins, "owned": owned.keys(), "stats": stats, "mission": mission,
		"star_pos": star_pos, "star_got": star_got, "star_guard": star_guard, "coin_pos": coin_pos,
		"portal": portal_pos, "vaults": vaults,
	})
	f.close()


func _load() -> bool:
	if not FileAccess.file_exists(SAVE_PATH):
		return false
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if f == null:
		return false
	var d: Variant = f.get_var()
	f.close()
	if typeof(d) != TYPE_DICTIONARY or int(d.get("v", 0)) != 1:
		return false
	# What the player has earned is read first: a world saved at another size is replaced,
	# and nothing else is lost with it.
	var hb: Array = d["hotbar"]
	for i in mini(hb.size(), 9):
		if NAMES.has(int(hb[i])):
			hotbar[i] = int(hb[i])
	if not hotbar.has(W_PICK):
		hotbar[0] = W_PICK
	sel = clampi(int(d["sel"]), 0, 8)
	night = d["night"]
	day_t = 0.7 if night else 0.0
	dusk = 1.0 if night else 0.0
	level = int(d.get("level", 1))
	xp = int(d.get("xp", 0))
	max_hp = mini(MAX_HP + level - 1, 16)
	hp = max_hp
	mobs_on = d["mobs_on"]
	kills = int(d["kills"])
	third = d.get("third", true)
	world_no = int(d.get("world_no", 1))
	coins = int(d.get("coins", 0))
	for k: int in d.get("owned", []):
		owned[k] = true
	stats = d.get("stats", {})
	mission = int(d.get("mission", 0))
	for i in 9:
		if not _own(hotbar[i]):
			hotbar[i] = START_BAR[i]
	_apply_time()
	var raw: PackedByteArray = d["blocks"]
	var data := raw.decompress(SX * SZ * SY, FileAccess.COMPRESSION_ZSTD)
	if data.size() != SX * SZ * SY or not d.has("vaults"):
		return false
	blocks = data
	_scan_colmax()
	pos = d["pos"]
	spawn = d["spawn"]
	yaw = d["yaw"]
	pitch = d["pitch"]
	flying = d["flying"]
	portal_pos = d.get("portal", Vector3.INF)
	star_pos = d["star_pos"]
	star_got = d["star_got"]
	star_guard = d["star_guard"]
	coin_pos = d["coin_pos"]
	vaults = d["vaults"]
	_apply_time()
	return true


# ------------------------------------------------------------------- sound ----

## Hebrew needs BiDi layout. If this build's text server lacks it, reverse the
## string ourselves (keeping numbers and Latin words readable).
func _h(s: String) -> String:
	if bidi or s.is_empty():
		return s
	var out := ""
	var run := ""
	for ch in s.reverse():
		var code := ch.unicode_at(0)
		if (code >= 48 and code <= 57) or (code >= 65 and code <= 90) or (code >= 97 and code <= 122):
			run = ch + run
		else:
			out += run + ch
			run = ""
	return out + run


## Sounds are synthesised at startup, so the game ships no audio files.
func _tone(f0: float, f1: float, dur: float, vol: float, noise: float = 0.0) -> AudioStreamWAV:
	var rate := 22050
	var count := int(dur * rate)
	var data := PackedByteArray()
	data.resize(count * 2)
	var phase := 0.0
	for i in count:
		var k := float(i) / count
		phase += TAU * lerpf(f0, f1, k) / rate
		var s := signf(sin(phase)) * 0.5 + sin(phase) * 0.5
		s = lerpf(s, rng.randf_range(-1.0, 1.0), noise)
		data.encode_s16(i * 2, int(clampf(s * vol * (1.0 - k) * (1.0 - k), -1.0, 1.0) * 32000.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = rate
	wav.data = data
	return wav


func _build_sounds() -> void:
	var defs := {
		"coin": _tone(1200, 1900, 0.09, 0.2),
		"smash": _tone(160, 50, 0.3, 0.55, 0.5),
		"bolt": _tone(2200, 300, 0.2, 0.3, 0.45),
		"ice": _tone(1800, 2600, 0.15, 0.2),
		"spit": _tone(300, 150, 0.2, 0.25, 0.4),
		"place": _tone(520, 300, 0.08, 0.3),
		"break": _tone(220, 90, 0.13, 0.4, 0.6),
		"boom": _tone(130, 30, 0.8, 0.6, 0.8),
		"boing": _tone(220, 760, 0.25, 0.3),
		"tick": _tone(900, 700, 0.03, 0.15),
		"click": _tone(700, 700, 0.04, 0.2),
		"fuse": _tone(1800, 1200, 0.35, 0.15, 0.85),
		"magic": _tone(400, 1500, 0.5, 0.25),
		"undo": _tone(600, 300, 0.15, 0.25),
		"jump": _tone(300, 520, 0.1, 0.12),
		"swing": _tone(500, 150, 0.12, 0.25, 0.5),
		"zap": _tone(1400, 400, 0.12, 0.2),
		"throw": _tone(250, 500, 0.15, 0.2, 0.2),
		"hit": _tone(300, 120, 0.12, 0.35, 0.3),
		"pop": _tone(500, 1100, 0.18, 0.35, 0.1),
		"ouch": _tone(260, 80, 0.3, 0.45, 0.2),
		"wave": _tone(180, 520, 0.6, 0.3, 0.1),
		"win": _tone(520, 1300, 0.5, 0.3),
	}
	for key: String in defs:
		var p := AudioStreamPlayer.new()
		p.stream = defs[key]
		add_child(p)
		sfx[key] = p


func _play(key: String) -> void:
	(sfx[key] as AudioStreamPlayer).play()
