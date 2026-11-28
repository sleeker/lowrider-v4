// ============================================================================
// cad/lowrider_v4_assembly.scad
// Complete Parametric 3D Assembly of the Australian Full-Sheet LowRider v4 CNC
//
// Includes:
//   - Structural 90x45 mm Pine Workbench Stand with lower full-sheet storage
//   - 1640 x 2880 x 136 mm Interlocking Torsion Box Table
//   - Replaceable 1260 x 2480 x 18 mm MDF Spoilboard
//   - Full 1220 x 2440 x 18 mm Plywood Workpiece (showing 20 mm perimeter clearance)
//   - 32 mm OD Metric Steel Y-Rail (2735 mm) + Y-Rail Clips + Belt Tensioners
//   - LowRider v4 Gantry: YZ Plates, Wheels, MGN12H Rails, T8 Leadscrews,
//     6.5 mm Aluminum XZ Plates, 2 x 1426 mm 32 mm OD X-Rails, 8 Braces,
//     Vector76 Front & Bottom Strut Plates (1429 mm, 8.0 mm wing), Core Carriage,
//     710W 240V 65 mm ER11 Router, and Jackpot3 Control Box.
//
// Usage:
//   Preview in OpenSCAD GUI or render headless PNG/STL via CLI.
//   Adjust GANTRY_Y_POS, CORE_X_POS, and Z_HEIGHT to verify full-sheet travel.
// ============================================================================

include <config.scad>
use <vendor/vector76/lr4_strut_plate_3d.scad>

// --- Interactive Positioning Controls ---
GANTRY_Y_POS     = 1100;  // 0 .. USABLE_Y (2480 mm)
CORE_X_POS       = 630;   // 0 .. USABLE_X (1260 mm)
Z_HEIGHT         = 35;    // 0 .. USABLE_Z (80 mm)

// --- Visibility Toggles ---
SHOW_BENCH       = true;
SHOW_TORSION_BOX = true;
SHOW_TOP_SKIN    = true;  // Set false to inspect internal torsion box grid!
SHOW_SPOILBOARD  = true;
SHOW_FULL_SHEET  = true;  // 1220 x 2440 mm full plywood sheet reference
SHOW_Y_RAIL      = true;
SHOW_GANTRY      = true;
SHOW_CORE_ROUTER = true;

$fn = 36;

// --- Derived Coordinate System ---
// Origin [0, 0, 0] is front-left-bottom corner of the Torsion Box top surface!
//   X = 0 .. TABLE_X (1640 mm, short axis = Gantry Beam)
//   Y = 0 .. TABLE_Y (2880 mm, long axis  = Table Length)
//   Z = 0 is the TOP face of the torsion box (spoilboard rests at Z = 0..18 mm)

WORK_ORIGIN_X = (TABLE_X - USABLE_X) / 2; // 190 mm from left table edge
WORK_ORIGIN_Y = (TABLE_Y - USABLE_Y) / 2; // 200 mm from front table edge

SHEET_ORIGIN_X = WORK_ORIGIN_X + SHEET_CLEARANCE_X; // 210 mm
SHEET_ORIGIN_Y = WORK_ORIGIN_Y + SHEET_CLEARANCE_Y; // 220 mm

// Gantry rail & table hardware positions
Y_RAIL_X       = TABLE_BORDER_X + 26;                // Near X-min edge (left rail)
Y_RAIL_Y0      = (TABLE_Y - Y_RAIL_LEN) / 2;         // Centered along table Y
Y_RAIL_Z       = TUBE_OD / 2 + 8;                    // Clip saddle lift above table

X_RAIL_X0      = (TABLE_X - X_RAIL_LEN) / 2;
STRUT_X0       = (TABLE_X - STRUT_LEN) / 2;
X_RAIL_Z_LOW   = SPOILBOARD_THICK + SHEET_THICKNESS + 55 + Z_HEIGHT;
X_RAIL_SEP_Z   = 86.0;                               // Vertical spacing between X tubes
X_RAIL_SEP_Y   = 86.0;                               // Horizontal offset (LR4 triangular truss)

// Echo calculated table & cut-list dimensions
echo_lr4_summary();

// ============================================================================
// MAIN ASSEMBLY
// ============================================================================
if (SHOW_BENCH)       workbench_stand();
if (SHOW_TORSION_BOX) torsion_box();
if (SHOW_SPOILBOARD)  spoilboard();
if (SHOW_FULL_SHEET)  full_sheet_workpiece();
if (SHOW_Y_RAIL)      y_rail_and_belts();
if (SHOW_GANTRY)      gantry_assembly(WORK_ORIGIN_Y + GANTRY_Y_POS);
if (SHOW_CORE_ROUTER) core_and_router(WORK_ORIGIN_X + CORE_X_POS, WORK_ORIGIN_Y + GANTRY_Y_POS);

// ============================================================================
// 1. WORKBENCH STAND (AU 90x45 mm Structural Pine, 6 Legs + Sheet Storage)
// ============================================================================
module workbench_stand() {
    leg_h = BENCH_WORK_Z - TB_TOTAL_HEIGHT;
    x0 = LEG_INSET_X;
    x1 = TABLE_X - LEG_INSET_X - STUD_W;
    y_positions = [LEG_INSET_Y, TABLE_Y / 2 - STUD_W / 2, TABLE_Y - LEG_INSET_Y - STUD_W];
    shelf_z = -TB_TOTAL_HEIGHT - leg_h + 180;

    color([0.78, 0.62, 0.42]) {
        // 6 double-laminated 90x90 mm legs (paired 90x45 mm pine)
        for (lx = [x0, x1])
            for (ly = y_positions)
                translate([lx, ly, -TB_TOTAL_HEIGHT - leg_h])
                    cube([STUD_W, STUD_W, leg_h]);

        // Top apron perimeter frame directly supporting torsion box
        translate([x0, LEG_INSET_Y, -TB_TOTAL_HEIGHT - STUD_W])
            cube([STUD_T, TABLE_Y - 2 * LEG_INSET_Y, STUD_W]);
        translate([TABLE_X - LEG_INSET_X - STUD_T, LEG_INSET_Y, -TB_TOTAL_HEIGHT - STUD_W])
            cube([STUD_T, TABLE_Y - 2 * LEG_INSET_Y, STUD_W]);

        for (ly = y_positions)
            translate([x0 + STUD_T, ly + STUD_W / 2 - STUD_T / 2, -TB_TOTAL_HEIGHT - STUD_W])
                cube([TABLE_X - 2 * LEG_INSET_X - 2 * STUD_T, STUD_T, STUD_W]);

        // Lower stretchers supporting full-sheet storage rack
        translate([x0, LEG_INSET_Y, shelf_z - STUD_W])
            cube([STUD_T, TABLE_Y - 2 * LEG_INSET_Y, STUD_W]);
        translate([TABLE_X - LEG_INSET_X - STUD_T, LEG_INSET_Y, shelf_z - STUD_W])
            cube([STUD_T, TABLE_Y - 2 * LEG_INSET_Y, STUD_W]);

        for (ly = y_positions)
            translate([x0 + STUD_T, ly + STUD_W / 2 - STUD_T / 2, shelf_z - STUD_W])
                cube([TABLE_X - 2 * LEG_INSET_X - 2 * STUD_T, STUD_T, STUD_W]);
    }

    // Lower full-sheet storage shelf (18 mm ply)
    color([0.72, 0.58, 0.40])
        translate([x0 + STUD_T, LEG_INSET_Y, shelf_z])
            cube([TABLE_X - 2 * LEG_INSET_X - 2 * STUD_T, TABLE_Y - 2 * LEG_INSET_Y, 18]);
}

// ============================================================================
// 2. TORSION BOX TABLE (1640 x 2880 x 136 mm, Interlocking 18 mm Grid)
// ============================================================================
module torsion_box() {
    long_pitch  = (TABLE_X - TB_RIB_THICK) / (TB_LONG_RIBS - 1);
    cross_pitch = (TABLE_Y - TB_RIB_THICK) / (TB_CROSS_RIBS - 1);

    // Bottom skin
    color([0.65, 0.50, 0.34])
        translate([0, 0, -TB_TOTAL_HEIGHT])
            cube([TABLE_X, TABLE_Y, TB_SKIN_THICK]);

    // Internal interlocking grid ribs
    color([0.82, 0.68, 0.48]) {
        for (i = [0 : TB_LONG_RIBS - 1])
            translate([i * long_pitch, 0, -TB_SKIN_THICK - TB_RIB_HEIGHT])
                cube([TB_RIB_THICK, TABLE_Y, TB_RIB_HEIGHT]);

        for (j = [0 : TB_CROSS_RIBS - 1])
            translate([0, j * cross_pitch, -TB_SKIN_THICK - TB_RIB_HEIGHT])
                cube([TABLE_X, TB_RIB_THICK, TB_RIB_HEIGHT]);
    }

    // Top skin (semi-transparent option if SHOW_TOP_SKIN = false)
    if (SHOW_TOP_SKIN) {
        color([0.74, 0.60, 0.44])
            translate([0, 0, -TB_SKIN_THICK])
                cube([TABLE_X, TABLE_Y, TB_SKIN_THICK]);
    } else {
        %translate([0, 0, -TB_SKIN_THICK])
            cube([TABLE_X, TABLE_Y, TB_SKIN_THICK]);
    }
}

// ============================================================================
// 3. REPLACEABLE SPOILBOARD (1260 x 2480 x 18 mm MDF)
// ============================================================================
module spoilboard() {
    color([0.62, 0.48, 0.32])
        translate([WORK_ORIGIN_X, WORK_ORIGIN_Y, 0])
            cube([SPOILBOARD_X, SPOILBOARD_Y, SPOILBOARD_THICK]);
}

// ============================================================================
// 4. FULL SHEET WORKPIECE REFERENCE (1220 x 2440 x 18 mm Plywood)
//    Demonstrates exact 20 mm clearance on all 4 sides inside usable envelope!
// ============================================================================
module full_sheet_workpiece() {
    color([0.92, 0.78, 0.52, 0.85])
        translate([SHEET_ORIGIN_X, SHEET_ORIGIN_Y, SPOILBOARD_THICK])
            cube([SHEET_X, SHEET_Y, SHEET_THICKNESS]);
}

// ============================================================================
// 5. 32 mm OD Y-RAIL, Y-CLIPS & BELT TERMINATIONS
// ============================================================================
module y_rail_and_belts() {
    // 32 mm OD stainless/steel Y rail (2735 mm)
    color([0.76, 0.78, 0.82])
        translate([Y_RAIL_X, Y_RAIL_Y0, Y_RAIL_Z])
            rotate([-90, 0, 0])
                difference() {
                    cylinder(d = TUBE_OD, h = Y_RAIL_LEN);
                    translate([0, 0, -1])
                        cylinder(d = TUBE_OD - 2 * TUBE_WALL, h = Y_RAIL_LEN + 2);
                }

    // Y-rail clips along rail (<= 300 mm center-to-center spacing)
    color([0.18, 0.20, 0.24])
        for (i = [0 : Y_CLIP_COUNT - 1]) {
            cy = Y_RAIL_Y0 + 40 + i * Y_CLIP_PITCH;
            translate([Y_RAIL_X, cy, 0])
                difference() {
                    translate([-26, -12, 0])
                        cube([52, 24, Y_RAIL_Z + TUBE_OD * 0.25]);
                    translate([0, -14, Y_RAIL_Z])
                        rotate([-90, 0, 0])
                            cylinder(d = TUBE_OD + 0.4, h = 28);
                }
        }

    // Y-axis belt holders & tension blocks at all 4 corners of minimum table footprint
    belt_x_min = TABLE_BORDER_X + 6;
    belt_x_max = TABLE_X - TABLE_BORDER_X - 24;
    belt_y_min = TABLE_BORDER_Y;
    belt_y_max = TABLE_Y - TABLE_BORDER_Y - 36;

    color([0.90, 0.35, 0.12]) {
        for (bx = [belt_x_min, belt_x_max])
            for (by = [belt_y_min, belt_y_max])
                translate([bx, by, 0])
                    cube([18, 36, 22]);
    }

    // 10 mm GT2 Y-belts running along both sides
    color([0.12, 0.12, 0.14]) {
        for (bx = [belt_x_min + 7, belt_x_max + 7])
            translate([bx, belt_y_min + 36, 12])
                cube([2.2, belt_y_max - belt_y_min - 36, 10]);
    }
}

// ============================================================================
// 6. LOWRIDER V4 GANTRY BEAM, YZ/XZ PLATES, 32 mm X-RAILS & STRUT PLATES
// ============================================================================
module gantry_assembly(gy) {
    // 2 x 32 mm OD Steel/Stainless X-Rails (1426 mm)
    // Lower-front tube and upper-rear tube forming the LR4 triangular truss
    color([0.76, 0.78, 0.82]) {
        // Upper rear rail
        translate([X_RAIL_X0, gy + X_RAIL_SEP_Y / 2, X_RAIL_Z_LOW + X_RAIL_SEP_Z])
            rotate([0, 90, 0])
                difference() {
                    cylinder(d = TUBE_OD, h = X_RAIL_LEN);
                    translate([0, 0, -1])
                        cylinder(d = TUBE_OD - 2 * TUBE_WALL, h = X_RAIL_LEN + 2);
                }
        // Lower rear rail (bottom of beam)
        translate([X_RAIL_X0, gy + X_RAIL_SEP_Y / 2, X_RAIL_Z_LOW])
            rotate([0, 90, 0])
                difference() {
                    cylinder(d = TUBE_OD, h = X_RAIL_LEN);
                    translate([0, 0, -1])
                        cylinder(d = TUBE_OD - 2 * TUBE_WALL, h = X_RAIL_LEN + 2);
                }
    }

    // 8 x 32 mm Gantry Braces (PETG-CF / PET-CF)
    color([0.16, 0.18, 0.22])
        for (i = [0 : NUM_BRACES - 1]) {
            bx = STRUT_X0 + i * BRACE_PITCH;
            translate([bx, gy - X_RAIL_SEP_Y / 2, X_RAIL_Z_LOW - 16])
                difference() {
                    // Triangular truss brace profile
                    hull() {
                        translate([0, X_RAIL_SEP_Y, 16])
                            rotate([0, 90, 0]) cylinder(d = TUBE_OD + 14, h = LR4_BRACE_THICK);
                        translate([0, X_RAIL_SEP_Y, 16 + X_RAIL_SEP_Z])
                            rotate([0, 90, 0]) cylinder(d = TUBE_OD + 14, h = LR4_BRACE_THICK);
                        translate([0, 12, 16])
                            cube([LR4_BRACE_THICK, 14, 72]);
                    }
                    // Cutouts for 32 mm OD tubes
                    translate([-1, X_RAIL_SEP_Y, 16])
                        rotate([0, 90, 0]) cylinder(d = TUBE_OD + 0.3, h = LR4_BRACE_THICK + 2);
                    translate([-1, X_RAIL_SEP_Y, 16 + X_RAIL_SEP_Z])
                        rotate([0, 90, 0]) cylinder(d = TUBE_OD + 0.3, h = LR4_BRACE_THICK + 2);
                }
        }

    // Genuine Vector76 Front & Bottom Strut Plates (1429 mm, 8.0 mm front wing for 32mm)
    color([0.85, 0.72, 0.48]) {
        // Front strut plate
        translate([STRUT_X0, gy - X_RAIL_SEP_Y / 2 + 12, X_RAIL_Z_LOW + 2])
            rotate([90, 0, 0])
                linear_extrude(height = STRUT_THICKNESS)
                    strut_plate(STRUT_LEN, NUM_BRACES, 0, STRUT_FRONT_WING);

        // Bottom strut plate
        translate([STRUT_X0, gy - X_RAIL_SEP_Y / 2 + 14, X_RAIL_Z_LOW - 16 - STRUT_THICKNESS])
            linear_extrude(height = STRUT_THICKNESS)
                strut_plate(STRUT_LEN, NUM_BRACES, 1, STRUT_BOTTOM_WING);
    }

    // Left (X-min) and Right (X-max) XZ Aluminum Plates + YZ Printed Plates + Wheels + Z-Drives
    for (side = [-1, 1]) {
        xz_x = (side == -1)
            ? STRUT_X0 - XZ_PLATE_THICKNESS
            : STRUT_X0 + STRUT_LEN;

        // 6.5 mm Aluminum XZ Plate
        color([0.82, 0.85, 0.88])
            translate([xz_x, gy - 55, X_RAIL_Z_LOW - 22])
                cube([XZ_PLATE_THICKNESS, 130, 145]);

        // YZ Plate + Wheel Trucks + Stepper + MGN12H Linear Rails + T8 Leadscrew
        yz_x = (side == -1) ? xz_x - 32 : xz_x + XZ_PLATE_THICKNESS + 14;
        color([0.18, 0.20, 0.24])
            translate([yz_x, gy - 95, 22])
                cube([18, 220, 210]);

        // Front & Rear Y-Axis Wheels (Left rides on 32 mm Y-rail; Right rides flat on table)
        wheel_z = (side == -1) ? Y_RAIL_Z + TUBE_OD / 2 + 11 : 11;
        wheel_x = (side == -1) ? Y_RAIL_X : yz_x + 9;
        color([0.90, 0.35, 0.12])
            for (wy = [gy - 85, gy + 110])
                translate([wheel_x - 7, wy, wheel_z])
                    rotate([0, 90, 0])
                        cylinder(d = 22, h = 14);

        // Dual 150 mm MGN12H Linear Rails on YZ plate
        rail_x = (side == -1) ? yz_x + 18 : yz_x - 10;
        color([0.55, 0.58, 0.62])
            for (ry = [gy - 42, gy + 58])
                translate([rail_x, ry, 55])
                    cube([10, 12, 150]);

        // T8 Leadscrew & NEMA 17 Z-Stepper
        lead_x = (side == -1) ? yz_x + 22 : yz_x - 4;
        color([0.75, 0.77, 0.80])
            translate([lead_x, gy + 10, 55])
                cylinder(d = 8, h = 165);
        color([0.15, 0.15, 0.17])
            translate([lead_x - 21, gy - 11, 215])
                cube([42.3, 42.3, 40]);

        // NEMA 17 Y-Drive Stepper
        color([0.15, 0.15, 0.17])
            translate([yz_x - (side == -1 ? 42 : -18), gy - 10, 42])
                cube([42.3, 42.3, 42.3]);
    }

    // Jackpot3 CNC Control Box mounted to front strut plate (X-min side)
    color([0.14, 0.16, 0.20])
        translate([STRUT_X0 + 45, gy - X_RAIL_SEP_Y / 2 - 22, X_RAIL_Z_LOW + 6])
            cube([115, 32, 62]);
}

// ============================================================================
// 7. LR4 CORE CARRIAGE + 710W 240V 65 mm ER11 ROUTER + DUST SHOE
// ============================================================================
module core_and_router(cx, gy) {
    router_y = gy - X_RAIL_SEP_Y / 2 - 48;
    router_z = SPOILBOARD_THICK + SHEET_THICKNESS + Z_HEIGHT;

    // LR4 Core Carriage riding on both 32 mm X-rails
    color([0.90, 0.35, 0.12])
        translate([cx - 62, gy - X_RAIL_SEP_Y / 2 - 18, X_RAIL_Z_LOW - 18])
            cube([124, 98, 125]);

    // X-Axis NEMA 17 Stepper on Core
    color([0.15, 0.15, 0.17])
        translate([cx - 21, gy + 36, X_RAIL_Z_LOW + 20])
            cube([42.3, 42.3, 40]);

    // 65 mm Split-Clamp Tool Mount (upper & lower clamps)
    color([0.16, 0.18, 0.22])
        for (cz = [X_RAIL_Z_LOW + 2, X_RAIL_Z_LOW + 64])
            translate([cx, router_y, cz])
                difference() {
                    union() {
                        cylinder(d = ROUTER_BODY_DIA + 16, h = 22);
                        translate([-44, 0, 0]) cube([88, 38, 22]);
                    }
                    translate([0, 0, -1]) cylinder(d = ROUTER_BODY_DIA, h = 24);
                }

    // 710W 240V 65 mm Compact Router (e.g. Genmitsu 710W ER11 / Makita RT0700C)
    translate([cx, router_y, router_z + ROUTER_COLLET_EXT]) {
        // Aluminum 65 mm cylindrical body
        color([0.75, 0.78, 0.82])
            cylinder(d = ROUTER_BODY_DIA, h = 115);
        // Top motor cap & speed dial
        color([0.10, 0.42, 0.48])
            translate([0, 0, 115])
                cylinder(d1 = ROUTER_BODY_DIA, d2 = 58, h = ROUTER_BODY_H - 115);
        // ER11 Spindle shaft + ER11-A nut
        color([0.25, 0.27, 0.30])
            translate([0, 0, -ROUTER_COLLET_EXT])
                cylinder(d = ER11_NUT_DIA, h = ROUTER_COLLET_EXT);
        // 6.35 mm (1/4") Carbide Endmill
        color([0.88, 0.82, 0.45])
            translate([0, 0, -ROUTER_COLLET_EXT - 26])
                cylinder(d = ENDMILL_1_4_IN, h = 26);
    }

    // Dust Shoe & 63.5 mm Vacuum Hose Port
    color([0.22, 0.24, 0.28, 0.80])
        translate([cx, router_y, router_z + 10])
            hull() {
                cylinder(d = ROUTER_BODY_DIA + 22, h = 18);
                translate([0, -56, 0]) cylinder(d = VAC_HOSE_OD + 8, h = 18);
            }
}
