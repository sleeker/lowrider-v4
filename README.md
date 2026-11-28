# LowRider v4 CNC — Australian Full-Sheet Build (`1220 × 2440 mm` + Clearance)

Parametric OpenSCAD models, manufacturing exports (`.stl` / `.dxf`), torsion box plans, and Australian sourcing/build documentation for a **V1 Engineering LowRider v4 CNC** sized to cut full **`1220 × 2440 mm`** sheets with perimeter clearance on all four sides, using **32 mm OD metric steel/stainless rails**, a **710 W 240 V 65 mm ER11 router**, and **hot-shed–ready PETG-CF / PET-CF** parts printed on a **Bambu Lab A1**.

Official V1 Engineering documentation: <https://docs.v1e.com/lowrider/>

---

## Key Build Specifications (`cad/config.scad`)

All machine dimensions are computed directly from the official V1 Engineering `calculator.js` offsets so changing `SHEET_X`, `SHEET_Y`, `SHEET_CLEARANCE_*`, or `XZ_PLATE_THICKNESS` updates every rail, strut plate, torsion box rib, and assembly model automatically.

| Parameter | Value | Notes |
| :--- | :--- | :--- |
| **Target Full Sheet** | `1220 × 2440 mm` | Easily fits both `1220 × 2440 mm` and AU `1200 × 2400 mm` sheets |
| **Usable Cutting Area** | `1260 × 2480 × 80 mm` | `+20 mm` clearance on every edge for full-perimeter cuts & clamping |
| **Gantry / Y Tubing** | **`32.0 mm` OD × `1.6 mm` wall** | Larger LR4 metric tube option (fits AU `31.8–32.0 mm` stainless/ERW steel) |
| **X-Axis Rails (×2)** | **`1426 mm`** each | `2 × 1426 = 2852 mm` → cuts from **1 × 3.0 m** Australian stock length |
| **Y-Axis Rail (×1)** | **`2735 mm`** | Cuts from **1 × 3.0 m** Australian stock length (`265 mm` spare) |
| **Strut Plates (×2)** | **`1429 mm`** (`8` braces) | Genuine Vector76 geometry with `front_wing_size = 8.0 mm` (mandatory for 32 mm tubes) |
| **10 mm GT2 Belts** | `X = 1609 mm`, `Y = 2 × 2935 mm` | Total `7479 mm` → order **8–9 m** fiberglass-core 10 mm GT2 belt |
| **Minimum Table Size** | `1552 × 2793 mm` | Flush belt-holder footprint (`6.5 mm` aluminum XZ plates) |
| **Torsion Box Table** | **`1640 × 2880 × 136 mm`** | Includes `~44 mm` protective border around belt holders + `18 mm` skins + `100 mm` interlocking grid |
| **Router / Spindle** | **710 W 240 V, `65 mm` OD, ER11** | Genmitsu 710 W 240 V ER11 (top-exit cord) or Makita RT0700C + ER11 adapter |
| **Hot-Shed Filament** | **PETG-CF** or **PET-CF** | Printable on open-frame **Bambu Lab A1** with `0.4/0.6 mm` hardened steel nozzle |

---

## Repository Layout

```text
.
├── .agents/                    # Antigravity workshop rules & skill bindings
├── BOM.md                      # Complete Australian BOM, filament guide, tube/router sourcing & cut list
├── AGENTS.md                   # AI collaborator & CAD verification guidelines
├── cad/
│   ├── config.scad             # Single source of truth (official V1E calculator.js formulas)
│   ├── lowrider_v4_assembly.scad   # Full 3D assembly: bench, torsion box, full sheet, 32 mm gantry & router
│   ├── cnc_strut_plates.scad       # Vector76 1429 mm front + bottom strut plates (32 mm wing = 8.0 mm)
│   ├── cnc_torsion_box_ribs.scad   # Interlocking half-lap 18 mm ply/MDF ribs with T-bone reliefs
│   ├── print_y_rail_clip_32mm.scad       # Heavy-duty 32 mm OD Y-rail clip (Qty: 10)
│   ├── print_y_rail_endcap_32mm.scad     # 32 mm OD steel tube dust/safety end-cap (Qty: 6)
│   ├── print_brace_spacer_jig_32mm.scad  # 183.57 mm brace spacing jig for square beam assembly (Qty: 2)
│   ├── print_router_mount_65mm_er11.scad # High-stiffness 65 mm split clamp for 710 W ER11 router (Qty: 2)
│   ├── print_cable_hose_clip_32mm.scad   # Snap-on 32 mm gantry tube cable & dust-hose clip (Qty: 4-6)
│   ├── print_er11_collet_rack.scad       # Side-table ER11 collet + 1/4" & 1/8" endmill organizer (Qty: 1)
│   ├── print_torsion_box_corner_jig.scad # 90-degree torsion box glue-up square (Qty: 4-8)
│   └── vendor/vector76/        # Genuine Jamie Vector76 LR4 strut plate OpenSCAD source (GPLv2)
├── exports/
│   ├── stl/                    # Generated 3D-printable STLs & 3D CNC/assembly previews
│   └── dxf/                    # Generated 1:1 mm 2D CNC profiles (strut plates, torsion box ribs)
├── scripts/
│   └── export-cad.sh           # Batch OpenSCAD CLI exporter (--hardwarnings)
├── stls/official/              # Local staging folder & manifest for official V1E Printables STLs
└── workshop/                   # Git submodule -> https://github.com/sleeker/workshop
```

---

## Quick Start

### Clone with `workshop` Submodule

```bash
git clone --recurse-submodules <repo-url>
# Or if already cloned:
git submodule update --init --recursive
```

### Regenerate All STLs & DXFs

Edit any dimension in [`cad/config.scad`](cad/config.scad) (e.g. caliper-measured plywood thickness `TB_RIB_THICK` or steel tube OD `TUBE_OD`) and run:

```bash
./scripts/export-cad.sh
```

### Official V1 Engineering Printed Parts

V1 Engineering's precision load-bearing STLs (`Core`, `YZ_Plate`, `Brace_32`, `Brace_Max_32`, `Y_Clip_32`, official Makita 65 mm dust shoe, and Jackpot3 control box) are licensed CC-BY-NC-SA 4.0 and distributed via Printables/MakerWorld so builders always receive the latest V1/V2/V3 revisions. Follow [`stls/official/README.md`](stls/official/README.md) for the exact **32 mm** file list, quantities, and Bambu Lab A1 PETG-CF / PET-CF slicer settings.
