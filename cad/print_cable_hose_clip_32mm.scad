// ============================================================================
// cad/print_cable_hose_clip_32mm.scad
// Snap-On 32 mm Gantry Tube Cable & Dust-Hose Support Clip
//
// Snaps directly onto the upper 32 mm OD X-gantry rail to keep the 240V router
// power cable, stepper wire loom, and grounded vacuum hose clear of the moving
// Core carriage across the full 1426 mm span.
//
// Quantity: 4-6 pcs along upper 32 mm gantry tube
// ============================================================================

include <config.scad>

tube_od        = TUBE_OD;          // 32.0 mm OD gantry tube
fit_clear      = PRINT_CLEAR_SNUG;
clip_h         = 18.0;             // Print height along Z
wall           = 3.8;
loom_dia       = 18.0;             // 240V AU power cable + stepper braided sleeve
tie_slot_w     = 5.2;              // Heavy-duty zip-tie / Velcro strap slot for vac hose
tie_slot_t     = 2.6;

$fn = 64;

tube_r  = tube_od / 2 + fit_clear;
outer_r = tube_r + wall;
loom_r  = loom_dia / 2;
loom_cy = outer_r + loom_r + 2.5;

total_x = max(2 * outer_r, 2 * (loom_r + wall) + 12);
total_y = outer_r + loom_cy + loom_r + wall;

assert_fits_bambu_a1([total_x, total_y, clip_h], "print_cable_hose_clip_32mm");

module cable_hose_clip_32mm() {
    difference() {
        union() {
            // 32 mm gantry tube C-clip
            cylinder(r = outer_r, h = clip_h);

            // Neck bridge + cable loom C-clip above tube
            translate([-8, 0, 0])
                cube([16, loom_cy, clip_h]);
            translate([0, loom_cy, 0])
                cylinder(r = loom_r + wall, h = clip_h);

            // Side Velcro/zip-tie saddle tab for grounded 63.5/70 mm vac hose
            translate([outer_r - 4, -8, 0])
                cube([14, 16, clip_h]);
        }

        // 32 mm tube bore + bottom snap opening (220 deg wrap)
        translate([0, 0, -0.5])
            cylinder(r = tube_r, h = clip_h + 1);
        translate([0, 0, -0.5])
            linear_extrude(height = clip_h + 1)
                polygon([
                    [0, 0],
                    [-outer_r * 1.4, -outer_r * 1.2],
                    [ outer_r * 1.4, -outer_r * 1.2]
                ]);

        // Cable loom bore + top snap-in entry
        translate([0, loom_cy, -0.5])
            cylinder(r = loom_r, h = clip_h + 1);
        translate([-loom_r * 0.58, loom_cy, -0.5])
            cube([loom_r * 1.16, loom_r + wall + 2, clip_h + 1]);

        // Zip-tie / Velcro slot on side saddle for dust hose
        translate([outer_r + 2.5, -tie_slot_w / 2, -0.5])
            cube([tie_slot_t, tie_slot_w, clip_h + 1]);
    }
}

cable_hose_clip_32mm();
