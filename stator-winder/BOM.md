# Bill of materials

Every size here was read from `original/BLDSWire.scad`. Nothing was measured on
the real machine. Each printed part exists three times under the same name:
`openscad/parts/<name>.scad` (the 2020 code), `solidcraft/parts/<name>.sc` (the
rebuild) and ready-to-use `solidcraft/step/<name>.step`, `solidcraft/3mf/<name>.3mf`
and `openscad/stl/<name>.stl`. SolidCraft's own list of the assembly is
`solidcraft/bom.csv`. The "Source" column says how far to trust a line:

- **from model**: the size or count is written in the model.
- **author**: stated by the author in the project log on Hackaday or in
  replies under the video. Not checked against the machine.
- **guess**: not in the model; inferred from holes and pockets. Needs the
  author's check.

## Printed parts

Quantities are the number of copies drawn in the model. Where the model
suggests a second copy, the note says so.

| # | File | Qty | What it is | Notes |
|---|------|-----|------------|-------|
| 1 | `openscad/parts/base_plate.scad` | 1 | Base frame, about 177 x 80 x 5 mm | 12 countersunk M3 holes |
| 2 | `openscad/parts/front_stand.scad` | 1 | Front stand | Holes for both top rods, 10.2 mm pocket on the X screw axis |
| 3 | `openscad/parts/back_stand.scad` | 1 | Back stand with NEMA14 face plate | 26 mm hole pattern, 22.2 mm pilot hole |
| 4 | `openscad/parts/front_stand_bracket.scad` | 1 | Base-to-front-stand bracket | Drawn for the +Y side only. The base plate has the same holes on the -Y side, so a mirrored second copy is likely: **guess** |
| 5 | `openscad/parts/back_stand_bracket.scad` | 1 | Base-to-back-stand bracket | Same remark as #4 |
| 6 | `openscad/parts/stator_motor_mount.scad` | 1 | Mount for the stator motor (NEMA17) | 42.3 mm pocket, 31 mm hole pattern, two captive M3 nuts |
| 7 | `openscad/parts/front_rod_clamp.scad` | 1 | Clamp for a top rod, front | Held by one stator motor screw |
| 8 | `openscad/parts/back_rod_clamp.scad` | 1 | Clamp for a top rod, back | Only one drawn; a second for the other rod is a **guess** |
| 9 | `openscad/parts/x_carriage_plate.scad` | 1 | X carriage plate | Carries the Z motor and the Z tower |
| 10 | `openscad/parts/x_nut_holder.scad` | 1 | Holder for the X lead-screw nut | Hangs under the X carriage plate on two M3 screws |
| 11 | `openscad/parts/x_nut_spacer.scad` | 1 | 17.5 mm spacer for #10 | Drawn on one screw only; a second copy for the other screw is a **guess** |
| 12 | `openscad/parts/z_rod_holder_bottom.scad` | 1 | Lower clamp for the vertical rods | |
| 13 | `openscad/parts/z_rod_holder_top.scad` | 1 | Upper clamp for the vertical rods | |
| 14 | `openscad/parts/z_column.scad` | 1 | 35 mm column of the Z tower | Overlaps #12 and #15 in the model; which of these were printed is open |
| 15 | `openscad/parts/z_column_top.scad` | 1 | 18 mm block marked "top" | Drawn in the same place as #14 |
| 16 | `openscad/parts/z_column_cap.scad` | 1 | 10 mm cap block of the Z tower | |
| 17 | `openscad/parts/z_carriage.scad` | 1 | Z carriage | Captive M3 nut for the Z lead screw |
| 18 | `openscad/parts/head_mount.scad` | 1 | Plate on the Z carriage | Carries nozzle, wire liner and rollers |
| 19 | `openscad/parts/nozzle.scad` | 1 | Wire nozzle | 2.4 mm channel |
| 20 | `openscad/parts/wire_liner.scad` | 1 | Wire inlet | 2.4 mm channel, 12 mm pocket |
| 21 | `openscad/parts/wire_roller_11.scad` | 1 | V-groove roller 11/7 mm | Quantity used on the machine is open |
| 22 | `openscad/parts/wire_roller_17.scad` | 1 | V-groove roller 17/14 mm | Same |
| 23 | `openscad/parts/wire_roller_20.scad` | 1 | V-groove roller 20/17 mm | Same |
| 24 | `openscad/parts/stator_hub.scad` | 1 | Hub on the stator motor shaft | 5.4 mm bore, 20 mm square boss |
| 25 | `openscad/parts/stator_adapter.scad` | 1 | Stator holder on the hub | Two M3 holes 16 mm apart, 4.5 mm centre hole |
| 26 | `openscad/parts/cone_bushing.scad` | 1 | Cone on a 10 x 40 mm shaft, 3.3 mm bore | Purpose not confirmed |
| 27 | `openscad/parts/hex_bushing.scad` | 1 | 18.5 mm hexagon, 30 mm long, 3.3 mm bore | Purpose not confirmed |
| 28 | `openscad/parts/end_plate.scad` | 1 | 3 mm plate at the front end of the base | Purpose not confirmed |
| 29 | `openscad/parts/end_bar.scad` | 1 | 4 mm bar at the front end of the base | Purpose not confirmed; overlaps the base plate in the model |

## Bought parts

### Motors

| Part | Qty | Size | Source |
|------|-----|------|--------|
| NEMA17 stepper, stator rotation | 1 | 42 mm frame, 39.72 mm body, 5 mm shaft | from model (`nema17(h=39.72)`, mount pocket and hub bore) |
| NEMA17 stepper, Z axis | 1 | 42 mm frame, 23 mm body ("pancake") | from model (`nema17()` default, cut-out in the X carriage plate) |
| NEMA14 stepper, X axis | 1 | 35 mm frame, 34 mm body, 5 mm shaft | from model (`nema14()`, 26 mm pattern in the back stand) |

Which motor drives which axis is not labelled in the model. The roles above
follow from where each motor sits: **guess**.

### Rods, screws and bearings

| Part | Qty | Size | Source |
|------|-----|------|--------|
| Top rods | 2 | 3.175 mm (1/8 in) x 122 mm | from model |
| Vertical guide rods, Z | 2 | 3.175 mm; length about 80-90 mm | diameter from model; length is a **guess** (holes are drawn 120 mm long, the tower ends about 89 mm up) |
| Lead screw, X | 1 | M3x0.5 threaded rod, about 100 mm | **author** for M3x0.5; the model has the captive M3 nut on this axis; length is a **guess** |
| Lead screw, Z | 1 | M3x0.5 threaded rod, about 50-60 mm | same |
| Shaft coupler 5 mm to M3 rod | 2 | | **guess**: no coupler is drawn |
| Bearing in the front stand | 1-2 | 10 mm outer diameter; 623ZZ (3 x 10 x 4 mm) would fit an M3 rod | **guess**: the model has a 10.2 x 9.1 mm pocket, which could also be a plain printed bearing for the 10 mm shaft of `cone_bushing` |
| Wire guide tube for nozzle and liner | 1-2 | fits a 2.4 mm channel | **guess** |

### Fasteners

All screw holes in the model are for M3 (3.0-3.4 mm holes, 6.2 mm countersinks,
hexagon pockets 6.2-6.5 mm across corners). Screw lengths are not in the model.

| Where | Count in model | Source |
|-------|----------------|--------|
| Base plate, countersunk from below | 12 holes | from model; length **guess** M3 x 16-20 |
| Brackets to stands | 3 per bracket | from model |
| NEMA14 to back stand | 4 | from model |
| Stator motor mount to front stand | 2 screws + 2 captive nuts | from model |
| Stator NEMA17 to its mount | 4 (one also holds the front rod clamp) | from model |
| Z NEMA17 to X carriage plate | 4 (the two rear ones line up with the Z tower holes, so they are probably long) | from model; long screws are a **guess** |
| X carriage plate to X nut holder | 2 long screws, about M3 x 45 | holes from model; length **guess** |
| Cross bolt in each Z rod holder | 2 x about M3 x 45-50 | holes from model (3.475 x 50 mm); a rod instead of a bolt is possible |
| Z carriage to head mount | 2-4 | from model |
| Head mount to nozzle and to wire liner | 2 + 2 | from model |
| Roller axles | 3 | **guess** |
| Stator hub set screws | 2 screws + 2 captive nuts | from model |
| Stator adapter set screws | 4 screws + 4 captive nuts | from model |
| Stator base to adapter | 2 countersunk | from model |
| Back rod clamp pinch screw | 1 | from model |
| Lead-screw nuts | 2 x M3 hex nut | from model (pockets in `z_carriage` and `x_nut_holder`) |

Rough total: 55-60 M3 screws and about 20 M3 nuts: **guess**.

### Electronics

The model contains no electronics. `gcode/bldc_wiring.py` writes plain G-code
(`G92`, `G90`, `M85`, `G1` with `X`, `Z`, `E`), so the machine needs a
controller that reads G-code and drives three steppers. The firmware is
described in `README.md`, "Electronics and firmware".

| Part | Qty | Source |
|------|-----|--------|
| RAMPS 1.6 board (on an Arduino Mega) with Marlin | 1 | **author** (project log: "Marlin+Ramps 1.6"); the Arduino Mega is implied by RAMPS |
| Stepper drivers | 3 | **guess** (three axes in the G-code: X, Z, E) |
| Power supply, 12 or 24 V | 1 | **guess** |
| Motor cables | 3 | **guess** |

### Workpiece

| Item | Size | Source |
|------|------|--------|
| Stator | 12 teeth | from `gcode/bldc_wiring.py` (`numStatorPoles = 12`) |
| Stator base holes | 2 x M3, 16 mm apart | from model (`stator_adapter`) |
| Winding wire | about 0.3 mm enamelled copper | **guess** from the 0.35 mm step per turn in the script |
