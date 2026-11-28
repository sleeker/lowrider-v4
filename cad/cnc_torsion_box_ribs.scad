// ============================================================================
// cad/cnc_torsion_box_ribs.scad
// Parametric Interlocking Half-Lap Cross Ribs for the 1640 x 2880 mm Torsion Box
//
// Designed for 18 mm structural plywood or MDF (measure actual stock thickness
// with calipers and set sheet_thickness before exporting DXF!).
//
// Note on Full-Sheet Length:
//   - Cross ribs are 1640 mm long (fit cleanly on a 1220 x 2440 mm sheet).
//   - Longitudinal ribs are 2880 mm long (cut as 2 spliced lengths of 1440 mm
//     joined with a 300 mm glued/screwed ply sister plate on either side).
//
// Export:
//   2D DXF: openscad -D export_2d=true -o exports/dxf/cnc_torsion_box_ribs.dxf cad/cnc_torsion_box_ribs.scad
// ============================================================================

include <config.scad>

export_2d       = false;
sheet_thickness = TB_RIB_THICK;     // Caliper-measured ply/MDF thickness (mm)
joint_clearance = TB_JOINT_CLEAR;   // +0.20 mm glue/mallet fit clearance
tool_dia        = ENDMILL_1_4_IN;   // 6.35 mm (1/4") upcut/compression bit
rib_height      = TB_RIB_HEIGHT;    // 100 mm rib height
nest_gap        = 24.0;             // >= 20 mm web spacing for tabs

// Derived slot width and half-lap depth
slot_w = sheet_thickness + joint_clearance;
slot_d = rib_height / 2;

// Longitudinal rib spacing along X (where cross ribs receive half-lap notches)
long_pitch  = (TABLE_X - sheet_thickness) / (TB_LONG_RIBS - 1);
cross_pitch = (TABLE_Y - sheet_thickness) / (TB_CROSS_RIBS - 1);

// Verify cross rib (1640 x 100 mm) and half-length longitudinal rib (1440 x 100 mm) fit CNC
assert_fits_lowrider_v4([TABLE_X, rib_height * 2 + nest_gap, sheet_thickness], "Torsion Box Ribs");

// 1x Full-Width Cross Rib (1640 x 100 mm) — Cut Qty: 11 (TB_CROSS_RIBS)
module cross_rib_2d() {
    difference() {
        square([TABLE_X, rib_height]);

        // Interior half-lap slots (skip outer perimeter ribs i = 0 and TB_LONG_RIBS - 1)
        for (i = [1 : TB_LONG_RIBS - 2]) {
            sx = i * long_pitch + sheet_thickness / 2;
            translate([sx, 0])
                tbone_edge_slot_2d(width = slot_w, depth = slot_d, tool_dia = tool_dia);
        }

        // Lightening & dust/wiring pass-through holes centered in each bay
        for (i = [0 : TB_LONG_RIBS - 2]) {
            bx = (i + 0.5) * long_pitch + sheet_thickness / 2;
            translate([bx, rib_height * 0.55])
                circle(d = 38, $fn = 36);
        }
    }
}

// 1x Half-Length Longitudinal Rib (1440 x 100 mm) — Cut Qty: 12 (2 halves x 6 ribs)
// Sister-splice at Y = 1440 mm (centered cleanly on the middle cross rib!)
module long_rib_half_2d() {
    half_len = TABLE_Y / 2; // 1440 mm
    difference() {
        square([half_len, rib_height]);

        // Half-lap slots from top edge matching cross ribs j = 1 .. 4 (j=0 is outer end, j=5 is splice)
        for (j = [1 : floor((TB_CROSS_RIBS - 1) / 2) - 1]) {
            sy = j * cross_pitch + sheet_thickness / 2;
            translate([sy, rib_height])
                rotate([0, 0, 180])
                    tbone_edge_slot_2d(width = slot_w, depth = slot_d, tool_dia = tool_dia);
        }

        // Half-notch at the center splice end (Y = 1440 mm) to straddle middle cross rib
        translate([half_len - slot_w / 2, rib_height - slot_d])
            square([slot_w / 2 + 1, slot_d + 1]);
    }
}

module nested_ribs_2d() {
    cross_rib_2d();
    translate([0, rib_height + nest_gap])
        long_rib_half_2d();
}

sheet_panel_extrude(thickness = sheet_thickness, export_2d = export_2d)
    nested_ribs_2d();
