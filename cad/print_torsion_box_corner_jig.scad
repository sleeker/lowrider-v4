// ============================================================================
// cad/print_torsion_box_corner_jig.scad
// 90-Degree Clamping Square & Glue-Up Jig for the 1640 x 2880 mm Torsion Box
//
// Keeps every interlocking 18 mm ply/MDF rib dead square (90 deg) during glue-up
// and brad-nailing. Includes large glue squeeze-out relief at the inside corner
// and F-clamp / Quick-Grip recesses along both legs.
//
// Quantity: 4-8 pcs (use simultaneously across multiple grid bays)
// ============================================================================

include <config.scad>

arm_len    = 130.0; // X & Y arm lengths (fits comfortably on Bambu Lab A1)
arm_width  = 28.0;  // Cross-section width
jig_height = 24.0;  // Z extrusion thickness (matches sturdy clamp pad)
glue_clear = 12.0;  // Corner cutout radius so wood glue never sticks to the jig

$fn = 48;

assert_fits_bambu_a1([arm_len, arm_len, jig_height], "print_torsion_box_corner_jig");

module torsion_box_corner_jig() {
    difference() {
        union() {
            // X & Y precision 90-degree arms
            cube([arm_len, arm_width, jig_height]);
            cube([arm_width, arm_len, jig_height]);

            // Diagonal brace truss for zero-flex squareness
            linear_extrude(height = jig_height)
                polygon([
                    [arm_width, arm_len - 18],
                    [arm_len - 18, arm_width],
                    [arm_len - 36, arm_width],
                    [arm_width, arm_len - 36]
                ]);
        }

        // Glue squeeze-out relief notch at inside corner [0, 0]
        translate([0, 0, -0.5])
            cylinder(r = glue_clear, h = jig_height + 1);

        // Clamp-bar locating cutouts along X arm
        for (cx = [52, 96])
            translate([cx, arm_width - 10, -0.5])
                cube([18, 12, jig_height + 1]);

        // Clamp-bar locating cutouts along Y arm
        for (cy = [52, 96])
            translate([arm_width - 10, cy, -0.5])
                cube([12, 18, jig_height + 1]);

        // Weight-reduction triangular pocket in center web
        translate([0, 0, -0.5])
            linear_extrude(height = jig_height + 1)
                polygon([
                    [arm_width + 6, arm_width + 6],
                    [arm_len - 46, arm_width + 6],
                    [arm_width + 6, arm_len - 46]
                ]);
    }
}

torsion_box_corner_jig();
