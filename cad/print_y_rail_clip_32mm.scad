// ============================================================================
// cad/print_y_rail_clip_32mm.scad
// Heavy-Duty 32 mm OD Metric Y-Rail Mounting Clip (Bambu Lab A1 Printable)
//
// Designed for Australian 31.8-32.0 mm OD steel/stainless tubing (1.6 mm wall).
// Prints flat on its back face with zero supports; tensile snap-arms lie in
// the XY plane so PETG-CF / PET-CF perimeters carry clamping force cleanly.
//
// Quantity for 2735 mm Y-rail (<= 300 mm pitch): 10 pcs
// ============================================================================

include <config.scad>
use <../workshop/scad-libs/fasteners.scad>

tube_od        = TUBE_OD;          // Measure tube with calipers (31.8 or 32.0 mm)
fit_clear      = PRINT_CLEAR_SNUG; // +0.18 mm radial clearance
clip_width     = 24.0;             // Print height along Z (Y-rail contact width)
base_lift      = 8.0;              // Rail bottom clearance above table surface
arm_wall       = 5.2;              // Heavy-duty wall thickness for PETG-CF
flange_ext     = 14.0;             // Mounting ear width per side
flange_thick   = 7.0;              // Screw flange height
screw_m        = 4;                // M4 wood/machine screw (counterbored)
grip_angle_deg = 225;              // Wrap angle (> 180 deg for positive snap retention)

$fn = 64;

tube_r    = tube_od / 2 + fit_clear;
outer_r   = tube_r + arm_wall;
center_y  = base_lift + tube_r;
total_x   = 2 * (outer_r + flange_ext);
total_y   = center_y + outer_r * sin(grip_angle_deg / 2 - 90 + 90); // conservative envelope

assert_fits_bambu_a1([total_x, center_y + outer_r, clip_width], "print_y_rail_clip_32mm");

// Print orientation: clip profile lies in XY plane, extruded along +Z = clip_width
module y_rail_clip_32mm() {
    open_half_angle = (360 - grip_angle_deg) / 2;
    cut_w = 2 * outer_r * sin(open_half_angle);

    difference() {
        union() {
            // Circular saddle body
            translate([0, center_y, 0])
                cylinder(r = outer_r, h = clip_width);

            // Base pedestal connecting saddle to table surface
            translate([-outer_r, 0, 0])
                cube([2 * outer_r, center_y, clip_width]);

            // Left & right mounting flanges with gussets
            translate([-(outer_r + flange_ext), 0, 0])
                cube([total_x, flange_thick, clip_width]);

            // 45-degree reinforcement gussets between flanges and saddle (clear of M4 screw head)
            for (sx = [-1, 1])
                scale([sx, 1, 1])
                    linear_extrude(height = clip_width)
                        polygon([
                            [outer_r - 4, flange_thick - 1],
                            [outer_r + 2.5, flange_thick - 1],
                            [outer_r - 4, flange_thick + 8]
                        ]);
        }

        // 32 mm OD rail bore
        translate([0, center_y, -0.5])
            cylinder(r = tube_r, h = clip_width + 1);

        // Top snap-in entry opening + chamfered lead-in tips (extends well past outer_r)
        translate([0, center_y, -0.5])
            linear_extrude(height = clip_width + 1)
                polygon([
                    [0, 0],
                    [-outer_r * 3.0 * sin(open_half_angle), outer_r * 3.0 * cos(open_half_angle)],
                    [ outer_r * 3.0 * sin(open_half_angle), outer_r * 3.0 * cos(open_half_angle)]
                ]);

        // M4 counterbored mounting screw holes (along +Y, perpendicular to table)
        for (sx = [-1, 1]) {
            hx = sx * (outer_r + flange_ext * 0.52);
            translate([hx, -0.5, clip_width / 2])
                rotate([-90, 0, 0])
                    bolt_clearance_hole(m = screw_m, length = flange_thick + 10);
            // Screw head flat seat clearance above flange
            translate([hx, flange_thick, clip_width / 2])
                rotate([-90, 0, 0])
                    cylinder(d = metric_head_dia(screw_m, 1.4), h = 25);
        }

        // Bottom wire/dust relief slot under rail
        translate([-5, -0.5, -0.5])
            cube([10, 2.5, clip_width + 1]);
    }
}

y_rail_clip_32mm();
