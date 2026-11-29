# Bill of Materials & Australian Build Guide — LowRider v4 (`1220 × 2440 mm` Full Sheet)

This BOM covers a complete Australian-sourced **V1 Engineering LowRider v4 CNC** built around:
- **Full Sheet Capacity**: `1220 × 2440 mm` sheet + `20 mm` clearance on every side (`1260 × 2480 mm` usable cutting area)
- **Larger Metric Rails**: **`32.0 mm` OD** (`31.8–32.0 mm` AU steel / 304 stainless steel tubing)
- **Router**: **710 W 240 V `65 mm` body compact router with ER11 collet**
- **3D Printer**: **Bambu Lab A1** (`256 × 256 × 256 mm` open-frame) printing for a **hot Australian shed**

---

## 1. Hot Australian Shed Filament Strategy (Bambu Lab A1)

V1 Engineering designs the LowRider v4 around **high stiffness (Young's modulus)** first and heat resistance second. In an uninsulated Australian shed where summer temperatures exceed `45–55 °C`, standard **PLA** will creep and sag under belt/bearing tension, while **standard PETG** is too flexible (`~1500–2000 MPa` modulus vs `~3000 MPa` for PLA) and **ABS/ASA/PC-CF** warp severely on an open-frame Bambu Lab A1.

### Mandatory Bambu Lab A1 Printer Prep
> Your [`workshop/machines/bambu-lab-a1.md`](workshop/machines/bambu-lab-a1.md) currently lists the stock **`0.4 mm` Stainless Steel nozzle**. Carbon-fiber filaments will erode a stainless nozzle within 1–2 spools!
> - **Install a Bambu Lab A1 Hardened Steel Hotend (`0.4 mm` or `0.6 mm`)** (~`$20 AUD` from Bambu Lab AU / local stockists). The A1 already ships with hardened steel extruder gears from the factory.
> - A **`0.6 mm` hardened steel nozzle** is strongly recommended for the `~2.7–3.2 kg` full LR4 print set: fewer clogs with CF fibers, faster prints, and stronger inter-layer bonding.

### Recommended Open-Frame Hot-Shed Filaments

| Filament | Stiffness (Flexural Modulus) | Heat Deflection (HDT) | Prints on Open-Frame A1? | Verdict for Hot AU Shed |
| :--- | :--- | :--- | :--- | :--- |
| **Bambu PET-CF** / **Polymaker Fiberon PET-CF** | `~5,500–6,000 MPa` *(~2× stiffer than PLA!)* | `~85–110 °C` unannealed (`~205 °C` annealed) | **Yes** (low warp; dry at 80 °C, print `285–300 °C` / `80–95 °C` bed) | **Best Overall** — highest rigidity + extreme heat resistance (especially for Core, Braces, Router Mount) |
| **Bambu PETG-CF** *(your initial pick)* | `~2,950 MPa` *(matches PLA stiffness)* | `~74 °C` *(+20 °C over PLA)* | **Yes — easiest** (`250–265 °C` / `70–80 °C` bed, minimal warp) | **Great Practical Choice** — easy to print on A1, PLA-level stiffness, safe in hot sheds |
| **Polymaker HT-PLA-GF** / Annealed HT-PLA | `~3,500–4,200 MPa` | `>100 °C` | **Yes** | Good alternative if you want zero stringing and high temp |
| Plain PETG | `~1,700 MPa` *(too flexible)* | `~70 °C` | Yes | **Avoid** for structural LR4 parts (gantry flex & chatter) |
| Standard PLA | `~3,000 MPa` | `~55 °C` *(creeps in AU summer)* | Yes | **Avoid** in hot uninsulated shed (fine only for test fit / jigs) |
| ASA / ABS / PC-CF | `~2,000–5,000 MPa` | `~95–130 °C` | **No** (warps without heated chamber) | **Avoid** on open-frame Bambu Lab A1 |

**Budget `3–4 kg`** of PETG-CF or PET-CF (official V1E full set uses `~2.7 kg`, plus our custom 32 mm accessories & extra 8th brace). **Dry filament before printing** (`65 °C` for PETG-CF, `80 °C` for PET-CF).

---

## 2. Official V1 Engineering 3D Printed Parts (`32 mm` Metric Build)

All **37 official `32 mm` STLs**, **official XZ plate DXFs**, and **reference STEP files** are downloaded and organized by infill % in [`stls/official/`](stls/official/README.md) (`29.5 mm` and `30 mm` files excluded; all 37 STLs verified to fit the Bambu Lab A1 `256 × 256 × 256 mm` bed):
- **Core Machine (`32 mm` variants)**: <https://www.printables.com/model/1034840-lowrider-4-cnc>
- **65 mm Tool Mount, Dust Shoe & TPU Bristles (Makita 700 / 710 W ER11)**: <https://www.printables.com/model/1033926-makita-701-tool-mount-and-dust-shoe-for-the-lowrid>
- **Jackpot3 Control Box**: <https://www.printables.com/model/1434650-jackpot3-box>

> **No supports, keep default orientation, 3–4 perimeters (0.4/0.6 mm hardened nozzle), rectilinear/gyroid infill.** Always print `Z_Stub` + `Z_Nut` first as a fit/skew test before printing the Core!

| Qty | Official File Name | Infill | Notes for `1429 mm` / `32 mm` Full-Sheet Build |
| :---: | :--- | :---: | :--- |
| 1 | `Core` | `30%` | Use PET-CF or PETG-CF (4 walls recommended for hot shed) |
| 1 | `YZ_Plate_Min` | `25%` | Check short-direction bridging in Bambu Studio |
| 1 | `YZ_Plate_Max` | `25%` | Check short-direction bridging in Bambu Studio |
| 1 | `FrontWheel_Min` & `FrontWheel_Max` | `20%` | 1 each |
| 1 | `BackWheel_Min` & `BackWheel_Max` | `20%` | 1 each |
| 1 set | `Y_Belt_MinF/B`, `Y_Belt_MaxF/B`, `*_Lock`, `*_Tension` | `30%` | 8 belt pieces total |
| 1 set | `ZStop_Min`, `ZStop_Max`, `Z_Stub_Min`, `Z_Stub_Max`, `2× Z_Nut` | `30%` | Test fit `Z_Stub` + `Z_Nut` + M5 nuts first |
| 1 | `X_Belt` | `30%` | Core X-belt termination |
| **1** | **`Brace_Max_32`** | **`60%`** | **32 mm variant** — X-max end brace (high infill for rigidity) |
| **1** | **`Brace_32`** *(end brace)* | **`60%`** | **32 mm variant** — X-min end brace (print at 60%) |
| **6** | **`Brace_32`** *(interior braces)* | **`30%`** | **32 mm variant** — `8` braces total for `1429 mm` strut (`201.57 mm` pitch) |
| **10** | **`Y_Clip_32`** *(or our custom clip below)* | `30%` | **32 mm variant** — `295 mm` spacing (`<= 300 mm` max per V1E) |
| 4 | `Temp_Strut` | `15%` | Temporary printed struts used to cut the permanent `1429 mm` CNC struts |
| 1 set | `Hose_Hook`, `Hose_Holder_Hook` (×2), `Hose_Holder_Shorty` (×2) | `30%` | Match your AU vac hose OD (`63.5 mm` or `70 mm`) |
| 1 set | **Makita 65 mm Tool Mount & Dust Shoe** (`model/1033926`) | `30–40%` | Fits 65 mm Genmitsu 710 W ER11 & Makita RT0700C; **use PET-CF or PETG-CF** |
| 1 | **Jackpot3 Control Box** (`model/1434650`) | `20%` | Mounts directly to front strut plate with M3×10 screws |

---

## 3. Custom OpenSCAD 3D Printed Parts (Generated in This Repo)

All parts below are parameterized from [`cad/config.scad`](cad/config.scad), verified for the **Bambu Lab A1 (`256 × 256 × 256 mm`)**, and exported via `./scripts/export-cad.sh`.

| Qty | Part Name | OpenSCAD Source | STL File | Material / Settings | Purpose |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 10 | **32 mm Heavy-Duty Y-Rail Clip** | [`print_y_rail_clip_32mm.scad`](cad/print_y_rail_clip_32mm.scad) | [`print_y_rail_clip_32mm.stl`](exports/stl/print_y_rail_clip_32mm.stl) | PETG-CF / PET-CF, 4 walls, 35% gyroid | Heavy-duty alternative/spare for `Y_Clip_32`, tuned to caliper-measured `31.8–32.0 mm` AU tube |
| 6 | **32 mm Tube Safety End-Cap** | [`print_y_rail_endcap_32mm.scad`](cad/print_y_rail_endcap_32mm.scad) | [`print_y_rail_endcap_32mm.stl`](exports/stl/print_y_rail_endcap_32mm.stl) | PETG-CF or TPU, 3 walls, 20% | Covers cut ends of 2× X-rails & 1× Y-rail (keeps dust out & protects hands) |
| 2 | **32 mm Brace Spacing Jig (`183.57 mm`)** | [`print_brace_spacer_jig_32mm.scad`](cad/print_brace_spacer_jig_32mm.scad) | [`print_brace_spacer_jig_32mm.stl`](exports/stl/print_brace_spacer_jig_32mm.stl) | PLA or PETG-CF, 3 walls, 20% | Snaps onto 32 mm X-rails between braces for dead-accurate `201.57 mm` strut hole alignment |
| 2 | **65 mm ER11 Split-Clamp Mount** | [`print_router_mount_65mm_er11.scad`](cad/print_router_mount_65mm_er11.scad) | [`print_router_mount_65mm_er11.stl`](exports/stl/print_router_mount_65mm_er11.stl) | **PET-CF / PETG-CF**, 5 walls, 40% | High-stiffness parametric 65 mm clamp (backup/custom mount for 710 W ER11 routers) |
| 4–6 | **32 mm Cable & Dust-Hose Clip** | [`print_cable_hose_clip_32mm.scad`](cad/print_cable_hose_clip_32mm.scad) | [`print_cable_hose_clip_32mm.stl`](exports/stl/print_cable_hose_clip_32mm.stl) | PETG-CF, 4 walls, 25% | Snaps to upper 32 mm gantry rail for 240 V cord, stepper sleeve & grounded vac hose |
| 1 | **ER11 Collet & Endmill Rack** | [`print_er11_collet_rack.scad`](cad/print_er11_collet_rack.scad) | [`print_er11_collet_rack.stl`](exports/stl/print_er11_collet_rack.stl) | PETG-CF, 3 walls, 20% | Mounts to torsion box edge; holds 8× ER11 collets, spare ER11-A nut, 6× 1/4" & 8× 1/8" bits |
| 4–8 | **90° Torsion Box Glue-Up Square** | [`print_torsion_box_corner_jig.scad`](cad/print_torsion_box_corner_jig.scad) | [`print_torsion_box_corner_jig.stl`](exports/stl/print_torsion_box_corner_jig.stl) | PLA or PETG-CF, 4 walls, 25% | Keeps `18 mm` torsion box grid ribs dead square during glue-up |

---

## 4. CNC Cut List & Torsion Box Sheet Goods

| Qty | Panel / Component | Source / DXF | Material & Thickness | Dimensions (`X × Y`) | Target Endmill / Notes |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 2 | **LR4 Strut Plates** (1× Front + 1× Bottom) | [`cnc_strut_plates.dxf`](exports/dxf/cnc_strut_plates.dxf) | `6 mm` MDF, Birch Ply, HDPE, or ACM (`<= 6.35 mm`) | `1429 × 83.5 mm` (front, `8.0 mm` wing) & `1429 × 78.5 mm` (bottom) | `3.175 mm` (`1/8"`) upcut bit (`3.5 mm` dogbones). Cut by the LR4 itself using printed `Temp_Strut` first! |
| 2 | **XZ Plates** *(Left & Right)* | Buy V1E Aluminum or cut from Printables DXF | `6.5 mm` (or `6.0 mm` AU) 6061-T6 Aluminum | Per V1E DXF | Buying pre-machined V1E Aluminum XZ plates is strongly recommended; if cutting `6.0 mm` AU plate, set `XZ_PLATE_THICKNESS = 6.0` in `cad/config.scad` |
| 2 | **Torsion Box Skins** (Top & Bottom) | Rip / scarf-join sheets | `18 mm` MDF or `17/18 mm` Structural Plywood | **`1640 × 2880 mm`** *(tiled from `1220 × 2440 mm` sheets)* | Splice seams staggered directly over interior grid ribs (requires **4 full `1220 × 2440` sheets** for top + bottom skins) |
| 11 | **Torsion Box Cross Ribs** | [`cnc_torsion_box_ribs.dxf`](exports/dxf/cnc_torsion_box_ribs.dxf) | `18 mm` MDF or Structural Ply | `1640 × 100 mm` | `6.35 mm` (`1/4"`) bit or table saw dadoes; **measure stock with calipers** and update `TB_RIB_THICK` first |
| 12 | **Torsion Box Long Rib Halves** (6 ribs × 2 halves) | [`cnc_torsion_box_ribs.dxf`](exports/dxf/cnc_torsion_box_ribs.dxf) | `18 mm` MDF or Structural Ply | `1440 × 100 mm` each (spliced to `2880 mm`) | Sister-join each splice pair over the center cross rib (`Y = 1440 mm`) with glued/screwed `300 × 90 mm` ply biscuits |
| 1 | **Sacrificial Spoilboard** | Straight cut + surface with LR4 | `18 mm` MDF | `1260 × 2480 mm` (or `1220 × 2440 mm` + narrow side strips) | Screw down with recessed nylon/brass screws or countersunk wood screws; surface flat with a surfacing bit once LR4 runs |
| 1 | **Workbench Base Frame** | Table/mitre saw | AU `90 × 45 mm` MGP10 Pine + `18 mm` lower shelf ply | Base footprint `1460 × 2600 × 714 mm` | 6× laminated `90 × 90 mm` legs + heavy-duty leveling feet + full-sheet storage rack underneath |

---

## 5. Australian Metric Tubing (`32 mm` OD Larger Rail Build)

V1 Engineering allows **29.5 mm, 30 mm, or 32 mm OD** steel tubing (`±0.2 mm`, wall `>= 1.3 mm` recommended; **never aluminum or carbon fiber**).

### Exact Cut Lengths
- **X-Axis Rails**: `2 × 1426 mm` (`2852 mm` combined → **1 × 3.0 m stock length**, `148 mm` spare)
- **Y-Axis Rail**: `1 × 2735 mm` (**1 × 3.0 m stock length**, `265 mm` spare)
- **Total Tubing to Buy**: **2 × 3.0 m lengths (6.0 m total)**

### Australian Sourcing Options
1. **Preferred (Maximum Rigidity & Rust-Free in Sheds)**: **304 Stainless Steel Round Tube — `31.8 mm` or `32.0 mm` OD × `1.6 mm` wall**
   - Suppliers: **Atlas Steels**, **Austral Wright Metals**, **Stirling's** (WA), **Cut Length Metals** (QLD/online), or local stainless tube stockists.
   - Ask for satin/320-grit or mill-finish seamless/welded 304 tube (`31.8 mm` = 1¼" sanitary/structural tube, within V1E's `±0.2 mm` tolerance of `32.0 mm` — still verify with calipers before printing `Brace_32` and `Y_Clip_32`!).
2. **Budget / Hardware Store Option**: **Bunnings Galvanised Steel Round Tube (`31.8 mm` OD × `1.2 mm` wall, 3 m lengths)**
   - Works with `32 mm` printed parts, though the `1.2 mm` wall is slightly thinner than V1E's `1.5–1.6 mm` ideal for full-sheet spans. For a full `1426 mm` X-span, **1.6 mm wall stainless or ERW steel is strongly recommended**.

---

## 6. Router / Spindle (`710 W 240 V 65 mm` with ER11 Collet — Australia)

1. **Best Plug-and-Play Match: Genmitsu 710 W 240 V Compact CNC Router (65 mm OD, Native ER11)**
   - **Why**: Native **ER11 collet chuck** (zero runout from aftermarket extensions, accepts `1 mm – 7 mm`, `1/8"`, and `1/4"` ER11 collets), **top-exit power cord** (doesn't clash with dust shoe or gantry), 6-speed dial (`6,500–30,000 RPM`), drops straight into V1E's official **65 mm Makita mount** (`model/1033926`) and our `print_router_mount_65mm_er11.stl`.
   - **AU Sourcing**: Umart, PC Byte, Amazon AU, eBay AU (verify **220–240 V AU plug** model!).
2. **Alternative: Makita RT0700C (710 W 240 V, 65 mm OD — Bunnings / Sydney Tools / Total Tools)**
   - Bulletproof local warranty and brushes everywhere in Australia, **but** uses a proprietary Makita collet shaft — requires a precision aftermarket **1/8" (`3.175 mm`) Makita collet** (e.g., Elaire / Adam's Bits Melbourne) or a **Makita-to-ER11 collet extension** (adds slight Z-height/runout).
3. **Recommended ER11 Collets & Starter Bits (AU)**:
   - ER11 precision collets: **`3.175 mm` (1/8")**, **`6.35 mm` (1/4")**, plus `3.0 mm` & `6.0 mm` metric collets.
   - Endmills (Adam's Bits / Carba-Tec / V1E): `6.35 mm` single-flute upcut, `6.35 mm` 2-flute compression (for ply/melamine), `3.175 mm` single-flute upcut (for cutting the `1429 mm` strut plates!), and a `25–32 mm` spoilboard surfacing bit.

---

## 7. V1 Engineering Specialty Hardware & Metric Fasteners

You can order the complete **LowRider v4 Hardware Kit + Aluminum XZ Plates + Jackpot3 Controller** directly from [V1Engineering.com](https://www.v1e.com/collections/lowrider-parts) (ships to Australia) or self-source locally:

### Motion, Electronics & Specialty Parts
| Qty | Part | Spec / Notes |
| :---: | :--- | :--- |
| 1 | **Control Board** | **Jackpot3 CNC Controller** (FluidNC, Wi-Fi WebUI, 5+ TMC2209 drivers) |
| 1 | **24 V Power Supply** | `24 V DC`, `>= 3 A` (`72 W+`, AU 240 V IEC/plug pack, Mean Well LRS-100-24 ideal) |
| 5 | **NEMA 17 Stepper Motors** | `>= 20 mm` shaft length, `>= 59–76 oz-in` (`0.45–0.55 N·m`, 1.8°) |
| 3 | **Stepper Extension Harnesses** | Long enough for `2.88 m` Y-axis & `1.43 m` X-axis |
| 3 | **GT2 Drive Pulleys** | `16T`, `10 mm` belt width, `5 mm` bore |
| 6 | **Smooth GT2 Idlers** | `20T`, `10 mm` belt width, `5 mm` bore |
| **8–9 m** | **10 mm GT2 Belt** | Fiberglass-reinforced rubber (**NO steel-core belt!** Exact need: `7.48 m`) |
| 5 | **Limit Switch Endstops** | Microswitches + wiring (`X-min`, `Y1`, `Y2`, `Z1`, `Z2` + Z touchplate!) |
| 14 | **608-2RS Bearings** | Standard skate bearings (`8 × 22 × 7 mm`) |
| 2 | **T8 Leadscrews + Brass Nuts** | `>= 145 mm` (150–200 mm), 4-start, `2 mm` pitch, `8 mm/rev` lead |
| 2 | **Flexible Shaft Couplers** | `5 mm` to `8 mm` |
| 4 | **MGN12H Linear Rails** | `150 mm` length with MGN12H carriages |
| 1 | **Grounded Vacuum Hose** | `63.5 mm` (`2.5"`) or `70 mm` steel-ribbed hose — **MUST be earth-grounded** to prevent static discharge killing the Jackpot controller! |
| 1 | **Blue Threadlocker (242)** & **PTFE Grease** | For pulley grub screws & MGN12H rails/leadscrews |

### Metric Fasteners (Bunnings / Boltmasters / Konnect / V1E Kit)
| Qty | Fastener | Purpose |
| :---: | :--- | :--- |
| 14 | **M8 × 40 mm Hex Head Bolts** | Bearing axles (`Core` & wheels) |
| 14 | **M8 Nylock Nuts** | Bearing axles |
| **65** | **M5 × 30 mm Button-Head Machine Screws** | Braces, strut plates, tool mount *(+5 extra for 8th brace!)* |
| **65** | **M5 Nylock Nuts** | Braces, strut plates, tool mount *(+5 extra for 8th brace!)* |
| 85 | **M3 × 10 mm Button-Head Machine Screws** | MGN12H rails, XZ plates, Jackpot3 box |
| 10 | **M2.5 × 12 mm Button-Head Machine Screws** | Endstop switches |
| 30 | **M4 × 20–25 mm Wood Screws** | `10×` Y-rail clips (`20 screws`), belt holders, ER11 collet rack |
| 1 box | **8G / 10G × 40–50 mm Wood Screws + PVA Wood Glue** | Torsion box skins & `90 × 45 mm` pine bench stand |
