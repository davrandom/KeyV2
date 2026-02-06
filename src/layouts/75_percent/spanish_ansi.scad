// 75% Spanish ANSI Layout (84 keys)
// Based on Machenike K500-B84 layout
// Spanish legends with ANSI physical layout

include <../layout.scad>

// 75% ANSI layout - 84 keys total
// Row 0: 15 keys (Esc + F1-F12 + Del + Ins)
// Row 1: 15 keys (number row + Backspace(2u) + PgUp)
// Row 2: 15 keys (Tab(1.5u) + QWERTY + backslash(1.5u) + PgDn)
// Row 3: 14 keys (Caps(1.75u) + home row + Enter(2.25u) + End)
// Row 4: 14 keys (LShift(2.25u) + Z row + RShift(1.75u) + Up + Del)
// Row 5: 11 keys (modifiers + Space(6.25u) + arrows)

k500_spanish_layout = [
  // Row 0: Function row (15 keys)
  // Esc, F1-F12, Del, Home (or Print/Pause depending on model)
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],

  // Row 1: Number row (15 keys)
  // º, 1-0, ', ¡, Backspace(2u), PgUp
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1],

  // Row 2: QWERTY row (15 keys)
  // Tab(1.5u), Q-P, `, +, \(1.5u), PgDn
  [1.5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1.5, 1],

  // Row 3: Home row (14 keys)
  // Caps(1.75u), A-Ñ, ´, Ç, Enter(2.25u), End
  [1.75, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2.25, 1],

  // Row 4: Shift row (14 keys)
  // LShift(2.25u), Z-., -, RShift(1.75u), Up, Del
  [2.25, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1.75, 1, 1],

  // Row 5: Bottom row (11 keys) - total 84 keys
  // Ctrl(1.25), Win(1.25), Alt(1.25), Space(6.25), AltGr(1), Fn(1), Ctrl(1), Left, Down, Right
  [1.25, 1.25, 1.25, 6.25, 1, 1, 1, 1, 1, 1, 1]
];

// Spanish legends for 84-key ANSI layout
// Using Unicode arrows with good font support: ↑ ↓ ← → ↵
// For best results, use a font like "Arial Unicode MS" or "Noto Sans"
k500_spanish_legends = [
  // Row 0: Function keys
  ["Esc", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12", "Del", "Ins"],

  // Row 1: Number row with Spanish characters
  ["º", "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "'", "¡", "←", "PgUp"],

  // Row 2: QWERTY with Spanish brackets
  ["Tab", "Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "`", "+", "\\", "PgDn"],

  // Row 3: Home row with Ñ
  ["Bloq", "A", "S", "D", "F", "G", "H", "J", "K", "L", "Ñ", "´", "↵", "Fin"],

  // Row 4: Shift row
  ["Shift", "Z", "X", "C", "V", "B", "N", "M", ",", ".", "-", "Shift", "↑", "Supr"],

  // Row 5: Bottom row with arrows (11 keys)
  ["Ctrl", "Win", "Alt", "", "AltGr", "Fn", "Menu", "Ctrl", "←", "↓", "→"]
];

// Alternative legends with secondary characters shown
k500_spanish_legends_full = [
  // Row 0: Function keys
  ["Esc", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12", "Del", "Ins"],

  // Row 1: Number row - primary characters only for cleaner look
  ["º", "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "'", "¡", "←", "PgUp"],

  // Row 2: QWERTY
  ["Tab", "Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "`", "+", "\\", "PgDn"],

  // Row 3: Home row - Ñ is essential for Spanish
  ["Bloq", "A", "S", "D", "F", "G", "H", "J", "K", "L", "Ñ", "´", "↵", "Fin"],

  // Row 4: Shift row
  ["Shift", "Z", "X", "C", "V", "B", "N", "M", ",", ".", "-", "Shift", "↑", "Supr"],

  // Row 5: Bottom modifiers and arrows (11 keys)
  ["Ctrl", "Win", "Alt", "", "AltGr", "Fn", "Menu", "Ctrl", "←", "↓", "→"]
];

module k500_spanish(profile) {
  layout(k500_spanish_layout, profile, k500_spanish_legends, row_sculpting_offset=0) children();
}

module k500_spanish_full(profile) {
  layout(k500_spanish_layout, profile, k500_spanish_legends_full, row_sculpting_offset=0) children();
}
