# Workshop Hardware & CAD Constraints

This project builds physical parts using the hardware documented in `workshop/`. Keep `workshop/` read-only unless explicitly updating shop equipment specs; write all project CAD (`.scad`), manufacturing exports (`.stl`, `.dxf`, `.svg`), and `BOM.md` files into this build repository.

## Mandatory Pre-Design Checks

1. **Read Workshop Specs Before Writing CAD**:
   - Read `workshop/machines/bambu-lab-a1.md`, `workshop/machines/lowrider-v4-cnc.md`, and `workshop/materials/reference-tolerances.md` before sizing parts or joints.
2. **Enforce Machine Envelopes**:
   - **Bambu Lab A1 (FDM)**: Max `256 × 256 × 256 mm`, `0.4 mm` nozzle, PLA/PETG/TPU only (no ABS/ASA/PC/PA open-frame). Call `assert_fits_bambu_a1([x, y, z], "name")` from `workshop/scad-libs/workshop.scad`.
   - **LowRider v4 CNC**: Max `1200 × 2400 mm` sheet (`1170 × 2370 mm` recommended net nesting area with `15 mm` edge margin, `~80 mm` Z). Call `assert_fits_lowrider_v4([x, y, z], "name")`.
3. **CNC & 3D Print Geometry Rules**:
   - Reuse `workshop/scad-libs/fasteners.scad` and `workshop/scad-libs/cnc_helpers.scad`.
   - All internal CNC joinery corners must include dogbone or T-bone reliefs (`>= 1.08 × endmill_dia`) for `6.35 mm` (`1/4"`) or `3.175 mm` (`1/8"`) bits.
   - Always parameterize `sheet_thickness` (never hardcode nominal `"18 mm"` plywood thickness).
4. **Deliverables Structure**:
   - Place parametric source files in `cad/`, generated print/cut artifacts in `exports/stl/` and `exports/dxf/`, and maintain an up-to-date `BOM.md` covering 3D prints, CNC sheet cuts, and off-the-shelf fasteners.
