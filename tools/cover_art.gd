extends RefCounted

## A falling king and the actual carved pieces, not a second chess set.
const Helpers = preload("res://tools/cover_art_helpers.gd")
const Pieces = preload("res://games/anti_chess/board/chess_mesh.gd")
const State = preload("res://games/anti_chess/board/chess_state.gd")
const Options = preload("res://games/anti_chess/anti_chess_options.gd")


## Ivory letterpress rather than another miniature crest.
static func design() -> Dictionary:
	return {
		"paper": Color("efe2c7"), "ink": Color("173d37"), "accent": Color("b58952"),
		"motif": "checker", "camera": Vector3(15, 22, -9),
		"photo": Rect2(-15, 340, 1054, 590),
		"lettering": [
			{"text": "ANTI", "at": Vector2(64, 160), "size": 135, "font": "serif"},
			{"text": "CHESS", "at": Vector2(50, 345), "size": 210, "font": "serif"},
			{"text": "GIVE IT ALL AWAY.", "at": Vector2(66, 982), "size": 36, "font": "mono"},
		],
	}


## The king tips away from the remaining pawn: giveaway, not checkmate.
static func build(parent: Node) -> Node:
	var root := Helpers.group(parent)
	var finish := Pieces.piece_material(Options.FINISH_CLASSIC)
	Helpers.mesh(root, Pieces.piece(State.KNIGHT, State.BLACK, Pieces.BRASS),
		Pieces.piece_material(Options.FINISH_CLASSIC, State.KNIGHT), Vector3(-0.8, 0, 0.1))
	var king := Helpers.mesh(root, Pieces.piece(State.KING, State.WHITE, Pieces.BRASS),
		finish, Vector3(0.05, 0.25, 0.45))
	king.rotation_degrees.z = -62
	Helpers.mesh(root, Pieces.piece(State.PAWN, State.WHITE, Pieces.BRASS),
		finish, Vector3(1.65, 0, -1.55))
	return root
