// Machenike K500-B84 Spanish Keyset
// 84-key 75% ANSI layout with Spanish legends
// Using slim flat profile (uniform height, no row sculpting)
// Stacked vertical legends: shifted char on top, main char on bottom

include <../includes.scad>

/* ============================================================================
   SINGLE EXTRUDER MULTI-MATERIAL PRINTING
   ============================================================================

   For "doubleshot" style legends with a single extruder printer:

   1. Set RENDER_MODE below to "legends" and render/export STL
   2. Print the legends (single layer, e.g., 0.2mm)
   3. LEAVE THEM on the bed - don't remove!
   4. Change filament to your keycap body color
   5. Set RENDER_MODE to "keycaps" and render/export STL
   6. Print the keycaps over the legends (make sure they align!)
   7. Tip: Use a powder-coated bed for best results

   The keys are printed upside-down with no dish for this technique.
   ============================================================================ */

// RENDER_MODE options:
// - "preview"  : Show the full layout normally (for visualization)
// - "legends"  : Render only the legend layer (print first)
// - "keycaps"  : Render only the keycap bodies (print second, over legends)
// - "single"   : Single key test (for testing fit)
RENDER_MODE = "keycaps";

// KEY GROUPS - Filter which keys to render (for multi-color slicer import)
// Set to 0 to render ALL keys, or 1-3 to render only that group
// Group 1: Letters (alphanumeric typing keys)
// Group 2: Modifiers (shift, ctrl, tab, enter, arrows, function keys, etc.)
// Group 3: Accents (esc, spacebar - special accent color)
RENDER_GROUP = 4;  // 0 = all, 1 = letters, 2 = modifiers, 3 = accents

// Layer height for legends (match your slicer settings)
LEGEND_LAYER_HEIGHT = 0.24;

// STEM TYPE - Switch compatibility
// Options: "cherry", "box_cherry", "alps", "choc", "rounded_cherry", "filled"
// - cherry: Standard Cherry MX (most common - Gateron, Kailh, etc.)
// - box_cherry: Kailh BOX switches
// - alps: Alps/Matias switches
// - choc: Kailh Choc low-profile switches
// - rounded_cherry: Cherry MX with rounded edges (better for resin printing)
// - filled: Solid stem (artisan display keycaps)
STEM_TYPE = "rounded_cherry";

// Stem slop - adjust if keys are too tight/loose on switch
// Default is 0.3mm. Increase if too tight, decrease if too loose.
// For upside-down printing, try 0.35-0.5 to compensate for elephant's foot
STEM_SLOP = 0.3;

// Which key to render in "single" mode (for testing)
TEST_KEY_SIZE = 2.25;
TEST_KEY_MAIN = "shift";
TEST_KEY_SHIFT = "";
TEST_KEY_ALTGR = "";
TEST_KEY_LEGENDS_ONLY = false;  // true = render only legend, false = render full keycap

/* ============================================================================
   FONT CONFIGURATION
   ============================================================================
   Choose a font that supports:
   - Spanish characters: Ñ, ñ, ¡, ¿, º, ´, `, ç
   - Arrow symbols: ↑ ↓ ← →
   - Brackets and symbols: [ ] { } @ # €

   Recommended fonts (check availability with Help > Font List in OpenSCAD):

   BEST OPTIONS (clean, modern, good symbol support):
   - "Arial Unicode MS"         - Excellent Unicode coverage (macOS/Windows)
   - "Helvetica Neue:style=Medium" - Clean, modern (macOS)
   - "Noto Sans:style=Medium"   - Google font, great Unicode support
   - "Roboto:style=Medium"      - Google font, clean look

   MONOSPACE OPTIONS (technical look):
   - "Menlo:style=Regular"      - macOS default monospace
   - "Monaco"                   - Classic Mac monospace
   - "DejaVu Sans Mono:style=Book" - Default in KeyV2, good coverage

   FALLBACK (should work everywhere):
   - "Arial:style=Bold"         - Universal availability
   - "Helvetica:style=Bold"     - Universal on macOS

   To install more fonts: Download Noto Sans from fonts.google.com
   ============================================================================ */

// Main font for alphanumeric legends
// LEGEND_FONT = "Menlo:style=Regular";
LEGEND_FONT = "Arial Rounded MT:style=Bold";

/* ============================================================================
   LAYOUT DATA - 84 keys total
   ============================================================================ */

layout_sizes = [
    [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,1],           // Row 0: F-keys (15)
    [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1],           // Row 1: Numbers (15)
    [1.5, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1.5, 1],       // Row 2: QWERTY (15)
    [1.75, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2.25, 1],        // Row 3: Home (14)
    [2.25, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1.75, 1, 1],        // Row 4: Shift (14)
    [1.25, 1.25, 1.25, 6.25, 1, 1, 1, 1, 1, 1]            // Row 5: Bottom (11)
];

/* ============================================================================
   SPANISH KEYBOARD LEGENDS - Stacked vertical format
   ============================================================================
   Format: [main_char, shifted_char, altgr_char] or just "single_legend"

   Spanish (Spain) layout key mappings:
   - Row 1: º/ª, 1/!|, 2/"@, 3/·#, 4/$, 5/%, 6/&¬, 7//, 8/(, 9/), 0/=, '/?, ¡/¿
   - Row 2: `/^[, +/*],
   - Row 3: ´/¨{, ç/Ç}
   - Row 4: ,/;, ./: -/_
   ============================================================================ */

// Main legends (bottom position on key) - primary/unshifted character
legends_main = [
    ["esc", "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12", "prtSc", "pause", "del"],
    ["º", "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "'", "¡", "←", "home"],
    ["tab", "Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "`", "+", "ç", "end"],
    ["caps", "A", "S", "D", "F", "G", "H", "J", "K", "L", "Ñ", "´", "enter", "pgUp"], // "↵",
    ["shift", "Z", "X", "C", "V", "B", "N", "M", ",", ".", "-", "shift", "↑", "pgDn"],
    ["ctrl", "opt", "cmd", "", "cmd", "fn", "opt", "←", "↓", "→"]
];

// Shifted legends (top position on key) - character with Shift held
// Empty string "" means no shifted legend for that key
legends_shift = [
    ["", "", "", "", "", "", "", "", "", "", "", "", "", "", ""],
    ["ª", "!", "\"", "·", "$", "%", "&", "/", "(", ")", "=", "?", "¿", "", ""],
    ["", "", "", "", "", "", "", "", "", "", "", "^", "*", "", ""],
    ["", "", "", "", "", "", "", "", "", "", "", "¨", "", ""],
    ["", "", "", "", "", "", "", "", ";", ":", "_", "", "", ""],
    ["", "", "", "", "", "", "", "", "", "", ""]
];

// AltGr legends (optional - could show on front of key or third position)
// These are the characters accessed with AltGr (Right Alt)
legends_altgr = [
    ["", "", "", "", "", "", "", "", "", "", "", "", "", "", ""],
    ["\\", "|", "@", "#", "", "∞", "", "", "", "", "", "", "", "", ""],
    ["", "", "", "€", "", "", "", "", "", "", "", "[", "]", "}", ""],
    ["", "", "", "", "", "", "", "", "", "", "", "{", "", ""],
    ["", "", "", "", "", "", "", "", "", "", "", "", "", ""],
    ["", "", "", "", "", "", "", "", "", "", ""]
];

/* ============================================================================
   KEY GROUPS - For multi-color printing
   ============================================================================
   Group 1: Letters (alphanumeric keys you type with)
   Group 2: Modifiers (function keys, arrows, shift, ctrl, etc.)
   Group 3: Accents (esc, spacebar - for a pop of color)

   Customize these to match your color scheme!
   ============================================================================ */
key_groups = [
    [3, 2, 2, 2, 2, 1, 1, 1, 1, 4, 4, 4, 4, 1, 1, 1],  // Row 0: esc=accent, F-keys=modifiers
    [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4],     // Row 1: numbers=letters, backspace/home=mod
    [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4],     // Row 2: tab=mod, letters, end=mod
    [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4],        // Row 3: caps=mod, letters, enter/pgUp=mod
    [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 4],        // Row 4: shifts=mod, letters, arrows=mod
    [2, 2, 2, 3, 4, 4, 4, 1, 1, 1]                      // Row 5: mods, spacebar=accent, arrows=mod
];

// Helper function to sum array elements
function sum_array(arr, i=0, acc=0) = i >= len(arr) ? acc : sum_array(arr, i+1, acc + arr[i]);

// Legend sizes
MAIN_LEGEND_SIZE = 4;      // Size for main character (bottom)
SHIFT_LEGEND_SIZE = 3.5;     // Size for shifted character (top) - smaller
ALTGR_LEGEND_SIZE = 3;   // Size for AltGr character (top right)

// Position offsets for stacked legends
// position [x, y] where y: -1 = top, 0 = center, 1 = bottom
MAIN_POS = [0, 0.5];       // Main char below center
SHIFT_POS = [-0.6, -0.6];  // Shifted char top left
ALTGR_POS = [0.6, -0.6];   // AltGr char top right

// Enable/disable AltGr legends on top of keycaps
SHOW_ALTGR_LEGENDS = true;

/* ============================================================================
   RENDERING
   ============================================================================ */

if (RENDER_MODE == "preview") {
    // Normal preview of the full layout with custom font
    render_full_keyboard(false);
}
else if (RENDER_MODE == "single") {
    // Single key for testing
    $font = LEGEND_FONT;
    $stem_type = STEM_TYPE;
    $stem_slop = STEM_SLOP;
    $stem_inner_slop = 0;  // Recommended for upside_down()
    slim() u(TEST_KEY_SIZE) upside_down()
        legend(TEST_KEY_MAIN, MAIN_POS, get_main_size(TEST_KEY_SIZE, TEST_KEY_MAIN))
        legend(TEST_KEY_SHIFT, SHIFT_POS, SHIFT_LEGEND_SIZE)
        legend(TEST_KEY_ALTGR, ALTGR_POS, ALTGR_LEGEND_SIZE) {
        $dish_type = "disable";
        $inset_legend_depth = LEGEND_LAYER_HEIGHT;

        if (TEST_KEY_LEGENDS_ONLY) {
            // Render only the legend
            if (TEST_KEY_SIZE >= 2) {
                stabilized(type=STEM_TYPE) dished() legends($inset_legend_depth);
            } else {
                dished() legends($inset_legend_depth);
            }
        } else {
            // Render full keycap
            if (TEST_KEY_SIZE >= 2) {
                stabilized(type=STEM_TYPE) key(true);
            } else {
                key(true);
            }
        }
    }
}
else if (RENDER_MODE == "legends") {
    // Render only legends for single-extruder multi-material
    render_full_keyboard_upside_down(true);  // legends only
}
else if (RENDER_MODE == "keycaps") {
    // Render keycap bodies for single-extruder multi-material
    render_full_keyboard_upside_down(false); // keycaps only
}

/* ============================================================================
   MODULES
   ============================================================================ */

module render_full_keyboard(preview_mode) {
    $font = LEGEND_FONT;
    $stem_type = STEM_TYPE;
    $stem_slop = STEM_SLOP;

    for (row = [0:len(layout_sizes)-1]) {
        for (col = [0:len(layout_sizes[row])-1]) {
            key_group = key_groups[row][col];

            // Skip keys not in the selected group (unless RENDER_GROUP is 0 = all)
            if (RENDER_GROUP == 0 || key_group == RENDER_GROUP) {
                key_size = layout_sizes[row][col];
                main_legend = legends_main[row][col];
                shift_legend = legends_shift[row][col];
                altgr_legend = SHOW_ALTGR_LEGENDS ? legends_altgr[row][col] : "";

                translate_u(col == 0 ? key_size/2 : sum_array([for (i = [0:col-1]) layout_sizes[row][i]]) + key_size/2, -row) {
                    slim() u(key_size)
                        legend(main_legend, MAIN_POS, get_main_size(key_size, main_legend))
                        legend(shift_legend, SHIFT_POS, SHIFT_LEGEND_SIZE)
                        legend(altgr_legend, ALTGR_POS, ALTGR_LEGEND_SIZE) {

                        if (key_size >= 2) {
                            stabilized(type=STEM_TYPE) key();
                        } else {
                            key();
                        }
                    }
                }
            }
        }
    }
}

module render_full_keyboard_upside_down(legends_only) {
    $font = LEGEND_FONT;
    $stem_type = STEM_TYPE;
    $stem_slop = STEM_SLOP;
    $stem_inner_slop = 0;  // Recommended for upside_down()

    for (row = [0:len(layout_sizes)-1]) {
        for (col = [0:len(layout_sizes[row])-1]) {
            key_group = key_groups[row][col];

            // Skip keys not in the selected group (unless RENDER_GROUP is 0 = all)
            if (RENDER_GROUP == 0 || key_group == RENDER_GROUP) {
                key_size = layout_sizes[row][col];
                main_legend = legends_main[row][col];
                shift_legend = legends_shift[row][col];
                altgr_legend = SHOW_ALTGR_LEGENDS ? legends_altgr[row][col] : "";

                translate_u(col == 0 ? key_size/2 : sum_array([for (i = [0:col-1]) layout_sizes[row][i]]) + key_size/2, -row) {
                    slim() u(key_size) upside_down()
                        legend(main_legend, MAIN_POS, get_main_size(key_size, main_legend))
                        legend(shift_legend, SHIFT_POS, SHIFT_LEGEND_SIZE)
                        legend(altgr_legend, ALTGR_POS, ALTGR_LEGEND_SIZE) {

                        $dish_type = "disable";
                        $inset_legend_depth = LEGEND_LAYER_HEIGHT;

                        if (legends_only) {
                            // Render only the legends
                            if (key_size >= 2) {
                                stabilized(type=STEM_TYPE) dished() legends($inset_legend_depth);
                            } else {
                                dished() legends($inset_legend_depth);
                            }
                        } else {
                            // Render the keycap body
                            if (key_size >= 2) {
                                stabilized(type=STEM_TYPE) key(true);
                            } else {
                                key(true);
                            }
                        }
                    }
                }
            }
        }
    }
}

// Calculate main legend size based on key and text
function get_main_size(key_size, legend_text) =
    len(legend_text) == 0 ? MAIN_LEGEND_SIZE :
    len(legend_text) >= 5 ? 3 :          // Long legends (Shift, Enter, etc.)
    len(legend_text) == 4 ? 3.5 :        // 4-char legends (Ctrl, etc.)
    len(legend_text) == 3 ? 4 :          // 3-char legends (Esc, Tab, etc.)
    len(legend_text) == 2 ? 4.5 :        // 2-char legends (F1, etc.)
    MAIN_LEGEND_SIZE;                     // Single char

/* ============================================================================
   INDIVIDUAL KEY EXAMPLES
   ============================================================================

   To render a single key with stacked legends:

   slim() legend("1", [0,0.5], 4) legend("!", [-0.6,-0.6], 3) key();

   Or for a key with all three legends (main bottom, shift top-left, altgr top-right):

   slim() legend("2", [0,0.5], 4) legend("\"", [-0.6,-0.6], 3) legend("@", [0.6,-0.6], 2.5) key();
*/

// slim() legend("1", [0,0.5], 4) legend("!", [-0.6,-0.6], 3) key();
// slim() legend("2", [0,0.5], 4) legend("\"", [-0.6,-0.6], 3) legend("@", [0.6,-0.6], 2.5) key();
// slim() u(2.25) legend("Shift", [0,0], 4) stabilized() key();
