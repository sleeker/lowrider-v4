// ============================================================================
// cad/print_er11_collet_rack.scad
// Side-Table ER11 Collet, Wrench & CNC Endmill Organizer Rack
//
// Mounts to the side apron of the 1640 x 2880 mm torsion box using M4 wood
// screws. Keeps your ER11 metric/imperial collets (1 mm - 7 mm + 1/8" + 1/4"),
// spare ER11-A nut, and active 6.35 mm (1/4") + 3.175 mm (1/8") endmills clean
// and organized right beside the LowRider v4 gantry.
//
// Quantity: 1 pc (fits easily on Bambu Lab A1 256 x 256 mm bed)
// ============================================================================

include <config.scad>
use <../workshop/scad-libs/fasteners.scad>

num_collets  = 8;                 // ER11 collets (e.g. 3, 3.175, 4, 5, 6, 6.35, 7 mm + spare)
num_bits_1_4 = 6;                 // 6.35 mm (1/4") shank endmill pockets
num_bits_1_8 = 8;                 // 3.175 mm (1/8") shank endmill pockets

rack_len     = 220.0;             // X width (<= 256 mm Bambu Lab A1)
rack_depth   = 76.0;              // Y depth from torsion box edge
rack_thick   = 22.0;              // Block height (Z)
back_plate_h = 46.0;              // Vertical mounting apron tab height
back_plate_t = 7.0;               // Mounting flange thickness

$fn = 48;

assert_fits_bambu_a1([rack_len, rack_depth, back_plate_h], "print_er11_collet_rack");

module er11_collet_rack() {
    collet_d = ER11_COLLET_OD + 0.7;    // 12.2 mm loose drop-in pocket
    nut_d    = ER11_NUT_DIA + 1.2;      // 20.2 mm spare ER11-A nut pocket
    bit_14_d = ENDMILL_1_4_IN + 0.65;   // 7.0 mm pocket for 1/4" & 6 mm shanks
    bit_18_d = ENDMILL_1_8_IN + 0.65;   // 3.825 mm pocket for 1/8" & 3 mm shanks

    difference() {
        union() {
            // Horizontal tray block
            cube([rack_len, rack_depth, rack_thick]);

            // Rear vertical mounting apron (against torsion box side)
            cube([rack_len, back_plate_t, back_plate_h]);

            // 45-degree reinforcement ribs between tray and rear apron
            for (rx = [12, rack_len / 2 - 2.5, rack_len - 17])
                translate([rx, back_plate_t, rack_thick])
                    rotate([90, 0, 90])
                        linear_extrude(height = 5)
                            polygon([[0, 0], [18, 0], [0, back_plate_h - rack_thick]]);
        }

        // Row 1 (back-center): ER11 collets (8x) + spare ER11-A nut
        collet_pitch = (rack_len - 54) / (num_collets - 1);
        for (i = [0 : num_collets - 1])
            translate([16 + i * collet_pitch, back_plate_t + 16, 4.0])
                cylinder(d = collet_d, h = rack_thick);

        // Spare ER11-A collet nut pocket on right end
        translate([rack_len - 18, back_plate_t + 20, 4.0])
            cylinder(d = nut_d, h = rack_thick);

        // Row 2 (middle): 6.35 mm (1/4") & 6 mm endmill shanks
        b14_pitch = (rack_len - 64) / (num_bits_1_4 - 1);
        for (i = [0 : num_bits_1_4 - 1])
            translate([20 + i * b14_pitch, back_plate_t + 40, 4.0])
                cylinder(d = bit_14_d, h = rack_thick);

        // Row 3 (front): 3.175 mm (1/8") & 3 mm endmill shanks
        b18_pitch = (rack_len - 40) / (num_bits_1_8 - 1);
        for (i = [0 : num_bits_1_8 - 1])
            translate([20 + i * b18_pitch, rack_depth - 12, 6.0])
                cylinder(d = bit_18_d, h = rack_thick);

        // 3 x M4 wood-screw mounting holes along rear apron
        for (mx = [30, rack_len / 2, rack_len - 30]) {
            translate([mx, -0.5, rack_thick + (back_plate_h - rack_thick) / 2])
                rotate([-90, 0, 0])
                    bolt_clearance_hole(m = 4, length = back_plate_t + 2);
            // Counterbore for pan/socket screw head
            translate([mx, back_plate_t - 3.0, rack_thick + (back_plate_h - rack_thick) / 2])
                rotate([-90, 0, 0])
                    cylinder(d = metric_head_dia(4, 1.2), h = 5.0);
        }

        // Front chamfer for clean edge feel
        translate([-1, rack_depth - 2.5, rack_thick - 2.5])
            rotate([45, 0, 0])
                cube([rack_len + 2, 5, 5]);
    }
}

er11_collet_rack();
