// Slim flat profile - uniform height across all rows
// Inspired by low-profile/chiclet style keycaps
// No sculpting between rows - all keys are identical profile

use <../functions.scad>
include <../settings.scad>

module slim_row(row=3, column=0) {
  // Slim, flat-top keycap with minimal height
  $key_shape_type = "rounded_square";

  // Standard key dimensions
  $bottom_key_width = 18.16;
  $bottom_key_height = 18.16;

  // Less taper than standard profiles for flatter sides
  $width_difference = 4;
  $height_difference = 4;

  // No tilt - completely flat top across all rows
  $top_tilt = 0;
  $top_tilt_y = 0;
  $top_skew = 0;

  // Shallow cylindrical dish for comfortable typing
  $dish_type = "cylindrical";
  $dish_depth = 0.5;
  $dish_skew_x = 0;
  $dish_skew_y = 0;

  // Slim total depth - low profile
  $total_depth = 7;

  // Standard wall thickness
  $wall_thickness = 3;
  $keytop_thickness = 1;

  // Rounded corners
  $corner_radius = 1;

  // No side sculpting - uniform shape
  $height_slices = 1;

  children();
}

// Alias for convenience - all rows are the same
module slim() {
  slim_row() children();
}
