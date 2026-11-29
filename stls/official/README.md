# Official V1 Engineering LowRider v4 STLs (`32 mm` Metric + `65 mm` Router)

All official V1 Engineering LowRider v4 STL/DXF/STEP files (licensed **CC-BY-NC-SA 4.0**) are downloaded locally and filtered strictly to the **`32 mm` OD metric rail** edition (`29.5 mm` and `30 mm` variants have been removed so there is zero risk of printing the wrong tube size).

> **Git / License Note**: Per V1 Engineering guidelines, all binary `.stl`, `.step`, `.dxf`, and `.pdf` files under `stls/official/` are gitignored and stay local in your workspace. To re-download on another machine, grab the 3 Printables ZIPs below:
> - **LowRider 4 CNC (`32 mm`)**: <https://www.printables.com/model/1034840-lowrider-4-cnc/files>
> - **65 mm Tool Mount & Dust Shoe**: <https://www.printables.com/model/1033926-makita-701-tool-mount-and-dust-shoe-for-the-lowrid/files>
> - **Jackpot3 Control Box**: <https://www.printables.com/model/1434650-jackpot3-box/files>

---

## Organized Bambu Studio Print Folders (`100%` Verified for Bambu Lab A1 `256 × 256 × 256 mm`)

Drag each numbered folder straight into **Bambu Studio** with its matching infill setting:

### `00-test-fit-first/` — Print FIRST (`30%` infill, 3–4 walls)
Verify M5 nut trap clearance and Bambu Lab A1 XYZ squareness before printing the Core!
- `z_stub_min.stl` (`Qty: 1`) — `34.0 × 32.5 × 41.0 mm`
- `z_stub_max.stl` (`Qty: 1`) — `34.0 × 32.5 × 41.0 mm`
- `z_nut.stl` (`Qty: 2`) — `24.0 × 25.8 × 25.2 mm`

### `01-infill-60pct-end-braces/` — End Braces (`60%` infill, `32 mm` OD)
- `brace_max_32.stl` (`Qty: 1`) — `147.1 × 129.1 × 18.0 mm` *(X-max end brace)*
- `brace_32_end_60pct.stl` (`Qty: 1`) — `139.7 × 129.1 × 18.0 mm` *(X-min end brace)*

### `02-infill-30pct-structural/` — Core, `32 mm` Braces, `32 mm` Y-Clips, Belts & `65 mm` Router Mount (`30%` infill)
- `core.stl` (`Qty: 1`) — `138.5 × 191.3 × 165.5 mm` *(use 4 walls in PET-CF / PETG-CF)*
- `brace_32.stl` (**`Qty: 6`**) — `139.7 × 129.1 × 18.0 mm` *(6 interior + 2 end braces = **8 braces total** for `1429 mm` strut)*
- `y_clip_32.stl` (**`Qty: 10`**) — `26.0 × 78.0 × 20.0 mm` *(spaced `295 mm` on center along the `2735 mm` Y rail)*
- `tool-mount-t-v1-makita.stl` (`Qty: 1`) & `tool-mount-b_makita.stl` (`Qty: 1`) — `80.3 × 98.8 × 19.5 mm` *(fits 710 W 65 mm ER11 / Makita RT0700C; print at 30–40% in PET-CF or PETG-CF)*
- `dust_shoe_makita.stl` (`Qty: 1`) — `140.1 × 126.9 × 43.0 mm`
- `dust_skirt_makita.stl` (`Qty: 1`) — `130.3 × 120.6 × 11.0 mm` *(check short-direction bridging!)*
- `x_belt.stl` (`Qty: 1`), `zstop_min.stl` (`Qty: 1`), `zstop_max.stl` (`Qty: 1`)
- Y-belt hardware (`Qty: 1` each): `y_belt_minf.stl`, `y_belt_minb.stl`, `y_belt_maxf.stl`, `y_belt_maxb.stl`, `y_belt_min_lock.stl`, `y_belt_max_lock.stl`, `y_belt_min_tension.stl`, `y_belt_max_tension.stl`
- Vacuum hose holders: `hose_hook_70.stl` (`Qty: 2`), `hose_holder_hook.stl` (`Qty: 2`), `hose_holder_shorty.stl` (`Qty: 2`)

### `03-infill-25pct-yz-plates/` — YZ Carriages (`25%` infill)
- `yz_plate_min_v1.stl` (`Qty: 1`) — `190.0 × 173.5 × 42.0 mm`
- `yz_plate_max_v1.stl` (`Qty: 1`) — `190.0 × 173.5 × 42.0 mm`
- *Verify internal bridges span the **short** direction in Bambu Studio preview before printing.*

### `04-infill-20pct-wheels-box/` — Wheel Trucks & Jackpot3 Enclosure (`20%` infill)
- `frontwheel_min.stl` (`Qty: 1`), `frontwheel_max.stl` (`Qty: 1`)
- `backwheel_min.stl` (`Qty: 1`), `backwheel_max.stl` (`Qty: 1`)
- `jackpot3-box.stl` (`Qty: 1`) — `126.7 × 68.8 × 122.4 mm`
- `jackpot3-lid.stl` (`Qty: 1`) — `129.4 × 71.5 × 127.4 mm`

### `05-infill-15pct-temp-strut/` — Temporary Struts (`15%` infill)
- `temp_strut_v1.stl` (**`Qty: 4`**) — `67.5 × 192.3 × 4.0 mm` *(used only while cutting permanent `1429 mm` CNC strut plates from `exports/dxf/cnc_strut_plates.dxf`)*

### `06-tpu-dust-bristles/` — Flexible Dust Skirt Bristles (**TPU 95A**)
- `tpu-bristles-22mm.stl` (`Qty: 1` standard) or `tpu-bristles-32mm-extra-long.stl` (`Qty: 1` extra-long for deeper bits)

### Additional Reference Folders
- `dxf-xz-plates/` — Official `xz-min-dxf-v1.dxf` & `xz-max-dxf.dxf` (for cutting `6.5 mm` or AU `6.0 mm` 6061-T6 aluminum XZ plates)
- `reference-step-and-pdf/` — Official V1E STEP files (`makita-step.step`, `jackpot3-box.step`, etc.) and Printables spec PDFs

---

## Bambu Lab A1 Hot-Shed Slicer Settings

- **Nozzle**: **`0.4 mm` or `0.6 mm` Hardened Steel Hotend** (required for CF filaments!)
- **Filament**: **Bambu PET-CF** (stiffest + highest heat tolerance) or **Bambu PETG-CF** (easiest open-frame print + PLA-level stiffness + `~74 °C` HDT); **TPU 95A** for `06-tpu-dust-bristles/`.
- **Supports**: **OFF** (keep default STL orientation).
- **Walls / Perimeters**: `4` walls with `0.4 mm` nozzle (`1.68 mm`) or `3` walls with `0.6 mm` nozzle (`1.80 mm`).
- **Layer Height**: `0.20–0.24 mm` (`0.4 mm` nozzle) or `0.28–0.32 mm` (`0.6 mm` nozzle, always `<= 80%` of nozzle diameter).
