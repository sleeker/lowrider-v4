// ============================================================================
// cad/cnc_strut_plates.scad
// Parametric LowRider v4 Front & Bottom Strut Plates (32 mm OD Metric Build)
//
// Wraps Jamie's official V1E-endorsed Vector76 LR4 strut plate generator
// (cad/vendor/vector76/lr4_strut_plate_3d.scad) with exact dimensions from
// cad/config.scad:
//   - strut_length     = 1429 mm (1260 mm usable X = 1220 sheet + 20 mm/side)
//   - num_braces       = 8 (201.57 mm pitch, 183.57 mm clear gap)
//   - front_wing_size  = 8.0 mm (mandatory <= 8.0 mm limit for 32 mm OD tubes!)
//   - bottom_wing_size = 5.5 mm
//   - dogbones         = 3.5 mm (for 1/8" / 3.175 mm endmill)
//
// Export:
//   2D DXF: openscad -D export_2d=true -o exports/dxf/cnc_strut_plates.dxf cad/cnc_strut_plates.scad
//   3D STL: openscad -o exports/stl/cnc_strut_plates.stl cad/cnc_strut_plates.scad
// ============================================================================

include <config.scad>
use <vendor/vector76/lr4_strut_plate_3d.scad>

// Top-level Customizer / CLI export toggle
export_2d       = false;
plate_thickness = STRUT_THICKNESS; // 6.0 mm (<= 6.35 mm MDF/ply/ACM/HDPE)
plate_gap       = 25.0;            // Nesting gap between front & bottom plates

// Verify both nested plates fit on LowRider v4 envelope (allows 90-deg rotation)
NESTED_X = STRUT_LEN;
NESTED_Y = (67.5 + 2 * STRUT_FRONT_WING) + plate_gap + (67.5 + 2 * STRUT_BOTTOM_WING);
assert_fits_lowrider_v4([NESTED_X, NESTED_Y, plate_thickness], "LR4 Strut Plates (Front + Bottom)");

module lr4_strut_plates_2d() {
    // Front strut plate (top) — front_wing_size = 8.0 mm for 32 mm OD rails
    translate([0, STRUT_FRONT_WING])
        strut_plate(STRUT_LEN, NUM_BRACES, 0, STRUT_FRONT_WING);

    // Bottom strut plate (nested above with safe tab clearance)
    translate([0, 67.5 + 2 * STRUT_FRONT_WING + plate_gap + STRUT_BOTTOM_WING])
        strut_plate(STRUT_LEN, NUM_BRACES, 1, STRUT_BOTTOM_WING);
}

sheet_panel_extrude(thickness = plate_thickness, export_2d = export_2d)
    lr4_strut_plates_2d();
