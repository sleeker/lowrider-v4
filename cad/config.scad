// ============================================================================
// cad/config.scad
// Single Source of Truth — Australian Metric Full-Sheet LowRider v4 CNC
//
// Targets:
//   - Full sheet stock: 1220 x 2440 mm (+ side clearance for full perimeter cuts)
//   - Larger metric rails: 32.0 mm OD (fits AU 31.8-32.0 mm steel/stainless tube)
//   - Spindle/Router: 710W 240V 65 mm body trim router with ER11 collet
//   - Printer: Bambu Lab A1 (256 x 256 x 256 mm, open-frame, PETG-CF / PET-CF)
//
// Official V1 Engineering LR4 Calculator Formulas:
//   Source: github.com/V1EngineeringInc/V1EngineeringInc-Docs/docs/lowrider/calculator.js
// ============================================================================

include <../workshop/scad-libs/workshop.scad>
include <../workshop/scad-libs/cnc_helpers.scad>

// --- 1. Target Sheet Stock & Side Clearances (mm) ---
SHEET_X            = 1220.0; // Full sheet width (also accommodates AU 1200 mm)
SHEET_Y            = 2440.0; // Full sheet length (also accommodates AU 2400 mm)
SHEET_THICKNESS    = 18.0;   // Reference workpiece thickness

// Extra usable cutting travel around all 4 edges of a 1220 x 2440 mm sheet
// Allows full-perimeter profiling with a 6.35 mm bit + edge clamping margin
// while keeping all 3 rails cleanly within 2 x 3000 mm AU stock tube lengths.
SHEET_CLEARANCE_X  = 20.0;   // Per side (+40 mm total X usable travel)
SHEET_CLEARANCE_Y  = 20.0;   // Per end  (+40 mm total Y usable travel)

USABLE_X           = SHEET_X + 2 * SHEET_CLEARANCE_X; // 1260 mm
USABLE_Y           = SHEET_Y + 2 * SHEET_CLEARANCE_Y; // 2480 mm
USABLE_Z           = 80.0;                            // Nominal Z travel

// --- 2. Gantry Tubes & Hardware (Australian Metric 32 mm Build) ---
TUBE_OD            = 32.0;   // Larger LR4 metric tube option (31.8-32.0 mm OD AU stock)
TUBE_WALL          = 1.6;    // Recommended 1.5-1.8 mm wall (304 stainless / ERW steel)
XZ_PLATE_THICKNESS = 6.5;    // 6.5 mm V1E aluminum XZ plates (set 6.0 for AU 6mm plate)

// Vector76 LR4 Strut Generator wing clearance limits:
//   32.0 mm tube -> <= 8.0 mm | 30.0 mm -> 10.8 mm | 29.5 mm -> 11.5 mm
STRUT_FRONT_WING   = 8.0;
STRUT_BOTTOM_WING  = 5.5;
STRUT_THICKNESS    = 6.0;    // 6 mm MDF / ply / ACM / HDPE (<= 6.35 mm per V1E docs)
STRUT_DOGBONE_DIA  = 3.5;    // Sized for 1/8" (3.175 mm) endmill

// --- 3. Official V1 Engineering LR4 Calculator Offsets & Derived Lengths ---
LR4_XRAIL_CORE        = 169.0;
LR4_YRAIL_MINUS_WORK  = 255.0;
LR4_YTABLE_MINUS_WORK = 313.0;
LR4_XBELT_EXTRA       = 180.0;
LR4_YBELT_EXTRA       = 200.0;
LR4_XTABLE_EXTRA      = 110.0;
LR4_XRAIL_CUSHION     = 3.0;

STRUT_LEN       = ceil(USABLE_X + LR4_XRAIL_CORE);               // 1429 mm (Qty: 2)
X_RAIL_LEN      = STRUT_LEN - LR4_XRAIL_CUSHION;                 // 1426 mm (Qty: 2)
Y_RAIL_LEN      = USABLE_Y + LR4_YRAIL_MINUS_WORK;               // 2735 mm (Qty: 1)

X_BELT_LEN      = STRUT_LEN + LR4_XBELT_EXTRA;                   // 1609 mm (Qty: 1)
Y_BELT_LEN      = Y_RAIL_LEN + LR4_YBELT_EXTRA;                  // 2935 mm (Qty: 2)
TOTAL_BELT_LEN  = X_BELT_LEN + 2 * Y_BELT_LEN;                   // 7479 mm (buy 8-9 m)

// Official Vector76 brace count & spacing formula for LR4 strut plates
LR4_BRACE_THICK = 18.0;
NUM_BRACES      = floor((STRUT_LEN - LR4_BRACE_THICK) / (165 + LR4_BRACE_THICK)) + 1; // 8
BRACE_PITCH     = (STRUT_LEN - LR4_BRACE_THICK) / (NUM_BRACES - 1);                   // 201.57 mm
BRACE_CLEAR_GAP = BRACE_PITCH - LR4_BRACE_THICK;                                      // 183.57 mm

// Y-rail clip count (V1E spec: max 300 mm center-to-center spacing)
Y_CLIP_MAX_PITCH = 300.0;
Y_CLIP_COUNT     = ceil((Y_RAIL_LEN - 80) / Y_CLIP_MAX_PITCH) + 1; // 10 clips
Y_CLIP_PITCH     = (Y_RAIL_LEN - 80) / (Y_CLIP_COUNT - 1);

// --- 4. Table & Torsion Box Dimensions (mm) ---
TABLE_MIN_X     = STRUT_LEN + 2 * XZ_PLATE_THICKNESS + LR4_XTABLE_EXTRA; // 1552 mm
TABLE_MIN_Y     = USABLE_Y + LR4_YTABLE_MINUS_WORK;                      // 2793 mm

// Protective perimeter border beyond flush belt holders (V1E recommends +25 to +50 mm)
TABLE_BORDER_X  = 44.0;  // Per side -> 1640 mm overall width
TABLE_BORDER_Y  = 43.5;  // Per end  -> 2880 mm overall length

TABLE_X         = TABLE_MIN_X + 2 * TABLE_BORDER_X; // 1640 mm
TABLE_Y         = TABLE_MIN_Y + 2 * TABLE_BORDER_Y; // 2880 mm

// Torsion box internal structure (parameterize measured sheet thickness before cutting!)
TB_SKIN_THICK   = 18.0;  // Top & bottom 18 mm MDF / structural plywood skins
TB_RIB_THICK    = 18.0;  // Internal grid rib thickness (measure actual stock!)
TB_RIB_HEIGHT   = 100.0; // Internal grid rib height
TB_TOTAL_HEIGHT = 2 * TB_SKIN_THICK + TB_RIB_HEIGHT; // 136 mm total box depth
TB_JOINT_CLEAR  = 0.20;  // Half-lap slot clearance for glue/mallet fit

TB_LONG_RIBS    = 6;     // Longitudinal ribs along Y (spacing ~324 mm)
TB_CROSS_RIBS   = 11;    // Cross ribs along X (spacing ~286 mm)

SPOILBOARD_THICK = 18.0; // Sacrificial 18 mm MDF spoilboard in work zone
SPOILBOARD_X     = USABLE_X; // 1260 mm
SPOILBOARD_Y     = USABLE_Y; // 2480 mm

// Workbench support stand (AU 90x45 mm MGP10 structural pine)
BENCH_WORK_Z    = 850.0; // Top of torsion box height from shed floor
STUD_W          = 90.0;
STUD_T          = 45.0;
LEG_INSET_X     = 90.0;
LEG_INSET_Y     = 140.0;

// --- 5. Router / Spindle (710W 240V 65 mm Body + ER11 Collet) ---
ROUTER_BODY_DIA    = 65.0;  // Genmitsu 710W ER11 / Makita RT0700C / Rat Rig ER11
ROUTER_BODY_H      = 195.0; // Approximate motor housing height
ROUTER_COLLET_EXT  = 34.0;  // ER11 collet nose + nut extension below housing
ER11_NUT_DIA       = 19.0;  // ER11-A hex nut OD
ER11_COLLET_OD     = 11.5;  // Standard ER11 collet max OD
VAC_HOSE_OD        = 63.5;  // 2.5" / 63.5 mm AU workshop vac hose (or 70 mm steel-rib)

// --- 6. 3D Printing Clearances (Bambu Lab A1 — PETG-CF / PET-CF @ 0.4/0.6 mm) ---
PRINT_CLEAR_PRESS = 0.08;   // Press-fit radial clearance
PRINT_CLEAR_SNUG  = 0.18;   // Snug/sliding radial clearance (slightly looser for CF filament)
PRINT_CLEAR_BOLT  = 0.20;   // Standard bolt radial clearance
PRINT_WALL_MIN    = 2.0;    // Minimum structural wall for hot-shed PETG-CF parts

// Helper to print derived calculator table to OpenSCAD console
module echo_lr4_summary() {
    echo("=== LOWRIDER V4 FULL-SHEET AUSTRALIAN BUILD SUMMARY ===");
    echo(str("Sheet stock:        ", SHEET_X, " x ", SHEET_Y, " mm (+", SHEET_CLEARANCE_X, " mm side clearance)"));
    echo(str("Usable cut area:    ", USABLE_X, " x ", USABLE_Y, " x ", USABLE_Z, " mm"));
    echo(str("Rail tubing (OD):   ", TUBE_OD, " mm OD x ", TUBE_WALL, " mm wall steel/stainless"));
    echo(str("X rails (Qty 2):    ", X_RAIL_LEN, " mm  (total ", 2 * X_RAIL_LEN, " mm -> 1x 3.0m AU length)"));
    echo(str("Y rail  (Qty 1):    ", Y_RAIL_LEN, " mm  (-> 1x 3.0m AU length)"));
    echo(str("Strut plates (2x):  ", STRUT_LEN, " mm  (", NUM_BRACES, " braces @ ", BRACE_PITCH, " mm pitch, wing=", STRUT_FRONT_WING, " mm)"));
    echo(str("Belts (10mm GT2):   X=", X_BELT_LEN, " mm (1x), Y=", Y_BELT_LEN, " mm (2x), Total=", TOTAL_BELT_LEN, " mm"));
    echo(str("Min table (V1E):    ", TABLE_MIN_X, " x ", TABLE_MIN_Y, " mm"));
    echo(str("Torsion box table:  ", TABLE_X, " x ", TABLE_Y, " x ", TB_TOTAL_HEIGHT, " mm"));
    echo(str("Y rail clips:       ", Y_CLIP_COUNT, " pcs @ ", Y_CLIP_PITCH, " mm pitch (<= 300 mm)"));
}
