// ============================================================================
// cad/print_router_mount_65mm_er11.scad
// High-Rigidity 65 mm Split-Clamp Mount for 710W 240V ER11 Compact Routers
//
// Compatible with:
//   - Genmitsu 710W 240V 65 mm ER11 Compact CNC Router (top-exit cord)
//   - Makita RT0700C / RT0702C 710W 240V (with aftermarket ER11 adapter)
//   - Rat Rig / Vevor 710W 65 mm ER11 trim routers
//
// Features:
//   - Parameterized 65.0 mm bore + adjustable split-clamp gap
//   - M5 socket-head clamping bolt + captured M5 hex nut trap (fasteners.scad)
//   - Dual rear mounting ears with M5 clearance slots for Core / custom Z-plate
//   - Print FLAT in XY with 5 walls + 40% gyroid in PETG-CF / PET-CF (hot shed!)
//
// Quantity: 2 pcs (upper clamp + lower clamp)
// Note: For the official V1E Core + dust-shoe interlock, also check Printables
//       model/1033926 (Makita 65mm mount & dust shoe).
// ============================================================================

include <config.scad>
use <../workshop/scad-libs/fasteners.scad>

router_dia      = ROUTER_BODY_DIA;  // 65.0 mm cylindrical body
bore_clear      = 0.25;             // +0.25 mm diameter clearance when relaxed
clamp_h         = 24.0;             // Clamp ring height (Z print height)
ring_wall       = 9.0;              // Thick PETG-CF structural wall
split_gap       = 3.5;              // Pinch slot gap
pinch_ear_len   = 18.0;             // Front clamping ear extension
back_offset     = 34.0;             // Router center to rear mounting face
mount_hole_span = 66.0;             // Rear M5 mounting bolt spacing (X)
mount_flange_w  = 92.0;             // Rear mounting flange width
mount_flange_t  = 12.0;             // Rear mounting flange thickness

$fn = 96;

bore_d   = router_dia + bore_clear;
outer_d  = bore_d + 2 * ring_wall;
total_x  = max(outer_d, mount_flange_w);
total_y  = back_offset + outer_d / 2 + pinch_ear_len;

assert_fits_bambu_a1([total_x, total_y, clamp_h], "print_router_mount_65mm_er11");

module router_mount_65mm() {
    difference() {
        union() {
            // Main 65 mm clamping collar
            cylinder(d = outer_d, h = clamp_h);

            // Rear mounting bridge + flange (tangent to collar -> rigid triangle)
            hull() {
                cylinder(d = outer_d * 0.85, h = clamp_h);
                translate([-mount_flange_w / 2, -back_offset, 0])
                    cube([mount_flange_w, mount_flange_t, clamp_h]);
            }

            // Front split-clamp pinch ears (+Y side)
            translate([-15, outer_d / 2 - 8, 0])
                cube([30, pinch_ear_len + 8, clamp_h]);
        }

        // 65 mm router body bore
        translate([0, 0, -0.5])
            cylinder(d = bore_d, h = clamp_h + 1);

        // Front split pinch slot
        translate([-split_gap / 2, 0, -0.5])
            cube([split_gap, outer_d / 2 + pinch_ear_len + 2, clamp_h + 1]);

        // M5 clamping bolt across front ears + captured M5 hex nut trap
        pinch_y = outer_d / 2 + pinch_ear_len * 0.48;
        translate([-16, pinch_y, clamp_h / 2])
            rotate([0, 90, 0])
                bolt_clearance_hole(m = 5, length = 32, fit = "standard");

        // M5 socket head counterbore (-X ear)
        translate([-16, pinch_y, clamp_h / 2])
            rotate([0, 90, 0])
                cylinder(d = metric_head_dia(5, 0.8), h = 6.0);

        // M5 captured hex nut trap (+X ear)
        translate([15.2, pinch_y, clamp_h / 2])
            rotate([0, -90, 0])
                hex_nut_trap(m = 5, depth = 5.5);

        // Rear M5 mounting bolts (2x horizontally through back face)
        for (sx = [-1, 1]) {
            hx = sx * mount_hole_span / 2;
            translate([hx, -back_offset - 0.5, clamp_h / 2])
                rotate([-90, 0, 0])
                    bolt_clearance_hole(m = 5, length = mount_flange_t + 20);
            // Front-access counterbore pocket for M5 socket head
            translate([hx, -back_offset + mount_flange_t, clamp_h / 2])
                rotate([-90, 0, 0])
                    cylinder(d = metric_head_dia(5, 1.5), h = 22);
        }

        // Subtle 45-deg top & bottom lead-in chamfers inside bore for smooth insertion
        translate([0, 0, -0.1])
            cylinder(d1 = bore_d + 2.0, d2 = bore_d, h = 1.2);
        translate([0, 0, clamp_h - 1.1])
            cylinder(d1 = bore_d, d2 = bore_d + 2.0, h = 1.2);
    }
}

router_mount_65mm();
