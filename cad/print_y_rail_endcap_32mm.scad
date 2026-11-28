// ============================================================================
// cad/print_y_rail_endcap_32mm.scad
// Press-Fit Safety End-Cap & Dust Plug for 32 mm OD Steel/Stainless Tubes
//
// Fits 32.0 mm OD x 1.6 mm wall tubing (ID = 28.8 mm). Protects fingers from
// sharp cut steel ends and keeps MDF dust out of hollow X & Y rails.
// Includes optional center wire-pass-through knockout (set wire_hole_d > 0).
//
// Quantity: 6 pcs (2 ends x 3 rails: 2x X-rails + 1x Y-rail)
// ============================================================================

include <config.scad>

tube_od      = TUBE_OD;           // 32.0 mm OD
tube_wall    = TUBE_WALL;         // 1.6 mm wall (adjust to 1.2 for Bunnings galv)
press_clear  = PRINT_CLEAR_PRESS; // 0.08 mm radial clearance on ribbed plug
cap_thick    = 4.0;               // Exposed outer flange thickness
plug_depth   = 18.0;              // Insertion depth inside steel tube
wire_hole_d  = 0.0;               // Set to e.g. 12.0 mm for hollow-tube wiring pass-through

$fn = 64;

tube_id = tube_od - 2 * tube_wall;
plug_od = tube_id - 2 * press_clear;

assert_fits_bambu_a1([tube_od, tube_od, cap_thick + plug_depth], "print_y_rail_endcap_32mm");

module rail_endcap_32mm() {
    difference() {
        union() {
            // Chamfered outer flange flush with 32 mm OD tube
            cylinder(d1 = tube_od - 2.0, d2 = tube_od, h = 1.2);
            translate([0, 0, 1.2])
                cylinder(d = tube_od, h = cap_thick - 1.2);

            // Slightly tapered hollow ribbed insertion plug
            translate([0, 0, cap_thick])
                cylinder(d1 = plug_od, d2 = plug_od - 0.6, h = plug_depth - 2.0);
            // Lead-in chamfer tip
            translate([0, 0, cap_thick + plug_depth - 2.0])
                cylinder(d1 = plug_od - 0.6, d2 = plug_od - 3.0, h = 2.0);

            // 3 crush ribs for snug retention across 1.2-1.8 mm tube wall variance
            for (rz = [cap_thick + 4.5, cap_thick + 9.5, cap_thick + 14.0])
                translate([0, 0, rz])
                    cylinder(d1 = plug_od + 0.35, d2 = plug_od - 0.1, h = 1.6);
        }

        // Hollow core inside plug so flex fingers can compress into steel tube
        translate([0, 0, cap_thick + 2.0])
            cylinder(d = plug_od - 5.0, h = plug_depth);

        // 4 expansion relief slots around plug perimeter
        for (a = [0 : 90 : 270])
            rotate([0, 0, a])
                translate([-1.2, 0, cap_thick + 3.0])
                    cube([2.4, plug_od, plug_depth]);

        // Optional wire pass-through hole
        if (wire_hole_d > 0) {
            translate([0, 0, -0.5])
                cylinder(d = wire_hole_d, h = cap_thick + 4.0);
        }
    }
}

rail_endcap_32mm();
