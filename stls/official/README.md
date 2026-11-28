# Official V1 Engineering LowRider v4 STLs (`32 mm` Metric + `65 mm` Router)

V1 Engineering's official LowRider v4 3D-printed parts are precision-engineered CAD models released under **CC-BY-NC-SA 4.0**. Per V1E guidelines, do **not** redistribute their official STL packs in public Git repositories — download the latest revisions directly from Printables/MakerWorld into this folder (`stls/official/` is gitignored for `.stl`/`.3mf`/`.zip` files).

## 1. Download Links

1. **LowRider 4 Core Machine Parts (Select `32 mm` Tube Variants!)**:
   - Printables: <https://www.printables.com/model/1034840-lowrider-4-cnc>
   - MakerWorld (includes Bambu Studio `.3mf` profiles!): <https://makerworld.com/en/models/976448-lowrider-4-cnc>
   - Thingiverse mirror: <https://www.thingiverse.com/thing:6907717>
2. **65 mm Tool Mount & Dust Shoe** *(fits Genmitsu 710 W 240 V ER11 & Makita RT0700C)*:
   - Printables: <https://www.printables.com/model/1033926-makita-701-tool-mount-and-dust-shoe-for-the-lowrid>
3. **Jackpot3 Control Board Box**:
   - Printables: <https://www.printables.com/model/1434650-jackpot3-box>
4. *(Optional — only if cutting your own aluminum XZ plates)* **Temporary Printable XZ Plates**:
   - Printables: <https://www.printables.com/model/1047962-printable-xz-plates-for-lowrider-4-consider-alu-in>

## 2. Exact `32 mm` Full-Sheet Checklist (`1429 mm` Strut / `8` Braces)

When unpacking the Printables ZIP, **only print the `32` tube-diameter variants** (`Brace_32`, `Brace_Max_32`, `Y_Clip_32`). Do **not** accidentally print the `29.5` (US 1" EMT) or `30` files!

- [ ] **Test Print First**: `Z_Stub_Min`, `Z_Stub_Max`, `2 × Z_Nut` (verify M5 nut fit and Bambu A1 XYZ squareness before printing the Core!)
- [ ] **Core & Carriages**: `1 × Core` (30%), `1 × YZ_Plate_Min` (25%), `1 × YZ_Plate_Max` (25%)
- [ ] **Wheels & Z-Stops**: `FrontWheel_Min/Max` (20%), `BackWheel_Min/Max` (20%), `ZStop_Min/Max` (30%)
- [ ] **Belts**: `Y_Belt_MinF/B`, `Y_Belt_MaxF/B`, `Y_Belt_Min/Max_Lock`, `Y_Belt_Min/Max_Tension`, `X_Belt` (all 30%)
- [ ] **32 mm Braces (`8` total for `1429 mm` beam)**:
  - `1 × Brace_Max_32` (**60% infill** — X-max end)
  - `1 × Brace_32` (**60% infill** — X-min end)
  - `6 × Brace_32` (**30% infill** — interior braces, spaced `201.57 mm` on center using `exports/stl/print_brace_spacer_jig_32mm.stl`)
- [ ] **32 mm Y-Rail Clips**: `10 × Y_Clip_32` (30%, spaced `295 mm` on center along the `2735 mm` Y rail) — *or use our custom heavy-duty `exports/stl/print_y_rail_clip_32mm.stl`*
- [ ] **Temporary Struts**: `4 × Temp_Strut` (15%) — used only until the machine cuts its own permanent `1429 mm` strut plates from `exports/dxf/cnc_strut_plates.dxf`
- [ ] **Router Mount & Dust Shoe**: Full 65 mm set from `model/1033926` (30–40% in PET-CF or PETG-CF)
- [ ] **Vac Hose Holders**: `Hose_Hook`, `2 × Hose_Holder_Hook`, `2 × Hose_Holder_Shorty` (30%)
- [ ] **Control Box**: `1 × Jackpot3 Box` from `model/1434650` (20%)

## 3. Bambu Studio Slicer Settings (Bambu Lab A1 — Hot AU Shed)

- **Nozzle**: Install a **`0.4 mm` or `0.6 mm` Hardened Steel Hotend** (required for CF filaments!)
- **Filament**: **Bambu PET-CF** (max rigidity + heat) or **Bambu PETG-CF** (easiest open-frame print + PLA stiffness + `~74 °C` HDT). Dry thoroughly before printing.
- **Supports**: **OFF** (all official LR4 parts are designed support-free in their default orientation).
- **Walls / Perimeters**: `3–4` walls (with `0.6 mm` nozzle, `3` walls = `1.8 mm`; with `0.4 mm` nozzle, `4` walls = `1.68 mm`).
- **Layer Height**: `0.20–0.24 mm` (`0.4 mm` nozzle) or `0.28–0.32 mm` (`0.6 mm` nozzle; stay `<= 80%` of nozzle diameter).
- **Bridging Check**: After slicing `YZ_Plate_*` and the Dust Skirt, preview the internal bridge layers to ensure bridge lines span the **short** direction, not the long direction.
