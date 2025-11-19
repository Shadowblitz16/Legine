extends Control
var mml_font = load("res://MML1/font/mml_font.png")
var font


# Called when the node enters the scene tree for the first time.
func _ready():
	# There should be an 8 pixel gap between left and top frame edges and the top left corner 
	# of the first character in the top line.

	# Most gaps are built in to the character mapping, but if you use the choice selection hand at 
	# the start of a line, the other option lines should start with a tab to keep things lined up.
	# There should be an 8 pixel gap between left and top frame edges and the top left corner 
	# of the first character in the top line.

	# Most gaps are built in to the character mapping, but if you use the choice selection hand at 
	# the start of a line, the other option lines should start with a tab to keep things lined up.

	var font = BitmapFont.new()
	font.add_texture(mml_font)

	font.add_char(0x0030, 0, Rect2(0, 0, 9, 12)) # 0
	font.add_char(0x0031, 0, Rect2(12, 0, 7, 12)) # 1
	font.add_char(0x0032, 0, Rect2(24, 0, 10, 12)) # 2
	font.add_char(0x0033, 0, Rect2(36, 0, 10, 12)) # 3
	font.add_char(0x0034, 0, Rect2(48, 0, 11, 12)) # 4
	font.add_char(0x0035, 0, Rect2(60, 0, 10, 12)) # 5
	font.add_char(0x0036, 0, Rect2(72, 0, 10, 12)) # 6
	font.add_char(0x0037, 0, Rect2(84, 0, 11, 12)) # 7
	font.add_char(0x0038, 0, Rect2(96, 0, 11, 12)) # 8
	font.add_char(0x0039, 0, Rect2(108, 0, 11, 12)) # 9
	font.add_char(0x00E7, 0, Rect2(120, 0, 8, 12)) # ç
	font.add_char(0x00DF, 0, Rect2(132, 0, 9, 12)) # ß
	font.add_char(0x0027, 0, Rect2(144, 0, 4, 12)) # '
	font.add_char(0x0021, 0, Rect2(156, 0, 6, 12)) # !
	font.add_char(0x003F, 0, Rect2(168, 0, 9, 12)) # ?
	font.add_char(0x005B, 0, Rect2(180, 0, 7, 12)) # [
	font.add_char(0x300C, 0, Rect2(180, 0, 7, 12)) # 「
	font.add_char(0x002A, 0, Rect2(192, 0, 7, 12)) # *
	font.add_char(0x30FB, 0, Rect2(192, 0, 7, 12)) # ・
	font.add_char(0x0028, 0, Rect2(204, 0, 7, 12)) # (
	font.add_char(0x0029, 0, Rect2(216, 0, 7, 12)) # )
	font.add_char(0x003A, 0, Rect2(228, 0, 6, 12)) # :

	font.add_char(0x0041, 0, Rect2(0, 12, 10, 12)) # A
	font.add_char(0x0042, 0, Rect2(12, 12, 8, 12)) # B
	font.add_char(0x0043, 0, Rect2(24, 12, 10, 12)) # C
	font.add_char(0x0044, 0, Rect2(36, 12, 9, 12)) # D
	font.add_char(0x0045, 0, Rect2(48, 12, 8, 12)) # E
	font.add_char(0x0046, 0, Rect2(60, 12, 8, 12)) # F
	font.add_char(0x0047, 0, Rect2(72, 12, 10, 12)) # G
	font.add_char(0x0048, 0, Rect2(84, 12, 9, 12)) # H
	font.add_char(0x0049, 0, Rect2(96, 12, 5, 12)) # I
	font.add_char(0x004A, 0, Rect2(108, 12, 7, 12)) # J
	font.add_char(0x004B, 0, Rect2(120, 12, 8, 12)) # K
	font.add_char(0x004C, 0, Rect2(132, 12, 8, 12)) # L
	font.add_char(0x004D, 0, Rect2(144, 12, 10, 12)) # M
	font.add_char(0x004E, 0, Rect2(156, 12, 9, 12)) # N
	font.add_char(0x004F, 0, Rect2(168, 12, 10, 12)) # O
	font.add_char(0x0050, 0, Rect2(180, 12, 8, 12)) # P
	font.add_char(0x0051, 0, Rect2(192, 12, 10, 12)) # Q
	font.add_char(0x0052, 0, Rect2(204, 12, 8, 12)) # R
	font.add_char(0x0053, 0, Rect2(216, 12, 8, 12)) # S
	font.add_char(0x0054, 0, Rect2(228, 12, 9, 12)) # T

	font.add_char(0x0055, 0, Rect2(0, 24, 9, 12)) # U
	font.add_char(0x0056, 0, Rect2(12, 24, 9, 12)) # V
	font.add_char(0x0057, 0, Rect2(24, 24, 11, 12)) # W
	font.add_char(0x0058, 0, Rect2(36, 24, 10, 12)) # X
	font.add_char(0x0059, 0, Rect2(48, 24, 9, 12)) # Y
	font.add_char(0x005A, 0, Rect2(60, 24, 8, 12)) # Z
	font.add_char(0x0061, 0, Rect2(72, 24, 8, 12)) # a
	font.add_char(0x0062, 0, Rect2(84, 24, 8, 12)) # b
	font.add_char(0x0063, 0, Rect2(96, 24, 8, 12)) # c
	font.add_char(0x0064, 0, Rect2(108, 24, 8, 12)) # d
	font.add_char(0x0065, 0, Rect2(120, 24, 8, 12)) # e
	font.add_char(0x0066, 0, Rect2(132, 24, 7, 12)) # f
	font.add_char(0x0067, 0, Rect2(144, 24, 8, 12)) # g
	font.add_char(0x0068, 0, Rect2(156, 24, 8, 12)) # h
	font.add_char(0x0069, 0, Rect2(168, 24, 3, 12)) # i
	font.add_char(0x006A, 0, Rect2(180, 24, 6, 12)) # j
	font.add_char(0x006B, 0, Rect2(192, 24, 7, 12)) # k
	font.add_char(0x006C, 0, Rect2(204, 24, 3, 12)) # l
	font.add_char(0x006D, 0, Rect2(216, 24, 11, 12)) # m
	font.add_char(0x006E, 0, Rect2(228, 24, 8, 12)) # n

	font.add_char(0x006F, 0, Rect2(0, 36, 8, 12)) # o
	font.add_char(0x0070, 0, Rect2(12, 36, 7, 12)) # p
	font.add_char(0x0071, 0, Rect2(24, 36, 7, 12)) # q
	font.add_char(0x0072, 0, Rect2(36, 36, 6, 12)) # r
	font.add_char(0x0073, 0, Rect2(48, 36, 7, 12)) # s
	font.add_char(0x0074, 0, Rect2(60, 36, 7, 12)) # t
	font.add_char(0x0075, 0, Rect2(72, 36, 7, 12)) # u
	font.add_char(0x0076, 0, Rect2(84, 36, 7, 12)) # v
	font.add_char(0x0077, 0, Rect2(96, 36, 11, 12)) # w
	font.add_char(0x0078, 0, Rect2(108, 36, 7, 12)) # x
	font.add_char(0x0079, 0, Rect2(120, 36, 7, 12)) # y
	font.add_char(0x007A, 0, Rect2(132, 36, 7, 12)) # z
	font.add_char(0x0026, 0, Rect2(144, 36, 9, 12)) # &
	font.add_char(0x0024, 0, Rect2(156, 36, 9, 12)) # $
	font.add_char(0x01B5, 0, Rect2(156, 36, 9, 12)) # Ƶ
	font.add_char(0x005C, 0, Rect2(168, 36, 10, 12)) # \
	font.add_char(0x00A5, 0, Rect2(168, 36, 10, 12)) # ¥
	font.add_char(0x002F, 0, Rect2(180, 36, 11, 12)) # /
	font.add_char(0x0020, 0, Rect2(192, 36, 8, 12)) # (space)
	font.add_char(0x005D, 0, Rect2(204, 36, 7, 12)) # ]
	font.add_char(0x300D, 0, Rect2(204, 36, 7, 12)) # 」
	font.add_char(0x007E, 0, Rect2(216, 36, 12, 12)) # ~
	font.add_char(0x301C, 0, Rect2(216, 36, 12, 12)) # 〜
	font.add_char(0x002D, 0, Rect2(228, 36, 8, 12)) # -

	font.add_char(0x25CB, 0, Rect2(0, 48, 11, 12)) # ○
	font.add_char(0x25B3, 0, Rect2(12, 48, 11, 12)) # △
	font.add_char(0x00D7, 0, Rect2(24, 48, 11, 12)) # ×
	font.add_char(0x25A1, 0, Rect2(36, 48, 11, 12)) # □
	font.add_char(0xE000, 0, Rect2(48, 48, 11, 12)) #  (L1)
	font.add_char(0xE001, 0, Rect2(59, 48, 12, 12)) #  (L2)
	font.add_char(0xE002, 0, Rect2(71, 48, 12, 12)) #  (R1)
	font.add_char(0xE003, 0, Rect2(83, 48, 13, 12)) #  (R2)
	font.add_char(0x002C, 0, Rect2(96, 48, 6, 12)) # ,
	font.add_char(0x0022, 0, Rect2(108, 48, 7, 12)) # "
	font.add_char(0x002E, 0, Rect2(120, 48, 6, 12)) # .
	font.add_char(0x2026, 0, Rect2(132, 48, 9, 12)) # …
	font.add_char(0x261E, 0, Rect2(144, 48, 12, 12)) # ☞
	font.add_char(0x002B, 0, Rect2(156, 48, 11, 12)) # +
	font.add_char(0x0025, 0, Rect2(168, 48, 10, 12)) # %
	font.add_char(0x00C4, 0, Rect2(180, 48, 10, 12)) # Ä
	font.add_char(0x00C0, 0, Rect2(192, 48, 10, 12)) # À
	font.add_char(0x00C2, 0, Rect2(204, 48, 10, 12)) # Â
	font.add_char(0x00C8, 0, Rect2(216, 48, 8, 12)) # È
	font.add_char(0x00CA, 0, Rect2(228, 48, 8, 12)) # Ê

	font.add_char(0x00C9, 0, Rect2(0, 60, 8, 12)) # É
	font.add_char(0x00CF, 0, Rect2(12, 60, 5, 12)) # Ï
	font.add_char(0x00CE, 0, Rect2(24, 60, 5, 12)) # Î
	font.add_char(0x00D6, 0, Rect2(36, 60, 10, 12)) # Ö
	font.add_char(0x00D4, 0, Rect2(48, 60, 10, 12)) # Ô
	font.add_char(0x00DC, 0, Rect2(60, 60, 9, 12)) # Ü
	font.add_char(0x00D9, 0, Rect2(72, 60, 9, 12)) # Ù
	font.add_char(0x00DB, 0, Rect2(84, 60, 9, 12)) # Û
	font.add_char(0x00C7, 0, Rect2(96, 60, 9, 12)) # Ç
	font.add_char(0x00E4, 0, Rect2(108, 60, 8, 12)) # ä
	font.add_char(0x00E0, 0, Rect2(120, 60, 8, 12)) # à
	font.add_char(0x00E2, 0, Rect2(132, 60, 8, 12)) # â
	font.add_char(0x00E8, 0, Rect2(144, 60, 8, 12)) # è
	font.add_char(0x00EA, 0, Rect2(156, 60, 8, 12)) # ê
	font.add_char(0x00E9, 0, Rect2(168, 60, 8, 12)) # é
	font.add_char(0x00EF, 0, Rect2(180, 60, 5, 12)) # ï
	font.add_char(0x00EE, 0, Rect2(192, 60, 5, 12)) # î
	font.add_char(0x00F6, 0, Rect2(204, 60, 9, 12)) # ö
	font.add_char(0x00F4, 0, Rect2(216, 60, 9, 12)) # ô
	font.add_char(0x00FC, 0, Rect2(228, 60, 7, 12)) # ü

	font.add_char(0x00F9, 0, Rect2(0, 72, 7, 12)) # ù
	font.add_char(0x00FB, 0, Rect2(12, 72, 7, 12)) # û
	font.add_char(0x03B1, 0, Rect2(24, 72, 11, 12)) # α
	font.add_char(0x03A9, 0, Rect2(36, 72, 10, 12)) # Ω
	font.add_char(0x003B, 0, Rect2(48, 72, 6, 12)) # ;
	font.add_char(0x003D, 0, Rect2(60, 72, 9, 12)) # =
	font.add_char(0x0009, 0, Rect2(72, 72, 12, 12)) # (tab)

	ResourceSaver.save("res://MML1/font/font.tres", font)


	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
