// ============================================================================
// cad/print_brace_spacer_jig_32mm.scad
// Precision 32 mm Gantry Brace Alignment & Spacing Jig
//
// Automatically matches BRACE_CLEAR_GAP from cad/config.scad (183.57 mm for
// the 1429 mm / 8-brace full-sheet gantry). Clips directly onto a 32 mm OD
// X-rail between adjacent braces during assembly so every brace lines up dead
// on the Vector76 strut plate M5 bolt holes with zero tape-measure error!
//
// Quantity: 2 pcs (use one on the top X-rail and one on the bottom X-rail)
// ============================================================================

include <config.scad>

tube_od      = TUBE_OD;           // 32.0 mm OD
spacer_len   = BRACE_CLEAR_GAP;   // Exact clear gap between 18 mm braces (183.57 mm)
wall_thick   = 4.0;
saddle_depth = 22.0;              // Saddle height wrapping 32 mm tube
lip_width    = 36.0;              // Contact face width against each brace

$fn = 48;

tube_r = tube_od / 2 + 0.35; // Easy slip-on/off jig clearance

assert_fits_bambu_a1([spacer_len, lip_width, saddle_depth + wall_thick], "print_brace_spacer_jig_32mm");

module brace_spacer_jig() {
    difference() {
        union() {
            // Main I-beam spine spanning exact brace clear gap
            translate([0, -lip_width / 2, 0])
                cube([spacer_len, lip_width, wall_thick]);

            // Center stiffening web along X
            translate([0, -4, 0])
                cube([spacer_len, 8, saddle_depth * 0.55]);

            // Left & right 32 mm tube saddle cradles at both ends
            for (sx = [0, spacer_len - 22])
                translate([sx, -lip_width / 2, 0])
                    cube([22, lip_width, saddle_depth]);
        }

        // 32 mm cylindrical cradle groove running along X
        translate([-1, 0, wall_thick + tube_r + 1.5])
            rotate([0, 90, 0])
                cylinder(r = tube_r, h = spacer_len + 2);

        // Weight-reduction lightening slots in spine
        for (lx = [38, spacer_len / 2 - 14, spacer_len - 66])
            translate([lx, -lip_width / 2 + 6, -0.5])
                cube([28, lip_width - 12, wall_thick + 1]);
    }
}

brace_spacer_jig();
