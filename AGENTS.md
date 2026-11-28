# AGENTS.md — LowRider v4 CNC Build Collaborator Guide

You are collaborating on an Australian full-sheet **V1 Engineering LowRider v4 CNC** build (`1220 × 2440 mm` sheet + `20 mm/side` clearance = `1260 × 2480 mm` usable envelope, **32 mm OD** metric steel/stainless rails, **710 W 240 V 65 mm ER11** router, and **1640 × 2880 × 136 mm** torsion box table).

## Fabrication Context (`workshop/` Submodule)

Always consult [`workshop/`](workshop/) before modifying CAD dimensions, fasteners, or tolerances (treat `workshop/` as read-only unless explicitly asked to update shared workshop specs):

- **3D Printer**: **Bambu Lab A1** (`256 × 256 × 256 mm` open-frame; [`workshop/machines/bambu-lab-a1.md`](workshop/machines/bambu-lab-a1.md)).
  - **Hot-Shed Filament Rule**: Because the machine will live in a hot Australian shed and prints on an open-frame Bambu Lab A1, target **PETG-CF** or **PET-CF** (requires upgrading the A1 from its stock stainless nozzle to a `0.4 mm` or `0.6 mm` **hardened steel** nozzle). Do **not** recommend ABS/ASA/PC-CF (open-frame warping) or standard PLA/plain PETG for load-bearing LR4 parts.
- **Target CNC**: **V1 Engineering LowRider v4 CNC** ([`workshop/machines/lowrider-v4-cnc.md`](workshop/machines/lowrider-v4-cnc.md)).
  - Note: Once this full-sheet (`1260 × 2480 mm` usable) machine is commissioned, offer to update `workshop/machines/lowrider-v4-cnc.md` and `workshop/scad-libs/workshop.scad` from `1200 × 2400 mm` to the actual measured envelope.
- **Shared Libraries**:
  - `include <../workshop/scad-libs/workshop.scad>` (loaded automatically via `cad/config.scad`)
  - `include <../workshop/scad-libs/cnc_helpers.scad>` (loaded automatically via `cad/config.scad`)
  - `use <../workshop/scad-libs/fasteners.scad>`

## Repository Conventions

1. **Single Source of Truth (`cad/config.scad`)**:
   - All rail lengths, strut lengths, brace counts, belt lengths, and table dimensions are derived strictly from the official V1 Engineering `calculator.js` offsets in [`cad/config.scad`](cad/config.scad). Never hardcode rail or strut lengths in individual part files.
   - Always keep `STRUT_FRONT_WING <= 8.0` when `TUBE_OD == 32.0` (Vector76 clearance limit for 32 mm tubes).
2. **Official V1E STLs vs. Custom OpenSCAD Parts**:
   - Never fabricate drop-in knockoffs of V1 Engineering's precision bearing/belt/leadscrew Core, YZ, or Brace STLs. Those must be downloaded directly from Printables (`model/1034840`, `32 mm` edition) into `stls/official/` per [`stls/official/README.md`](stls/official/README.md).
   - Put all parametric assemblies, CNC sheet panels (`cad/cnc_*.scad`), and custom 32 mm / ER11 / torsion-box printable parts (`cad/print_*.scad`) in `cad/`.
3. **Verification Before Commit**:
   - Run `./scripts/export-cad.sh` and confirm **zero warnings/errors** under `openscad --hardwarnings`.
   - Verify every printable `.stl` reports `Simple: yes` and `Volumes: 2` (single watertight manifold) and passes `assert_fits_bambu_a1()`.
   - Keep [`BOM.md`](BOM.md) synchronized whenever quantities, rail lengths, or sheet thicknesses change.
