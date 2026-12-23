# BLDC stator winding machine

A small 3D-printed machine that winds the coils of a brushless (BLDC) motor
stator. I built it in 2020; it is the machine from this video:

**[Bldc motor stator wiring machine - done (90 turns per coil)](https://www.youtube.com/watch?v=9rmAHlxA6Kw)**

![The machine as SolidCraft draws it](solidcraft/assembly.png)

People asked for the files. Here they are, twice:

- the **2020 OpenSCAD source**: one file, the way I wrote it, and the same
  code split into 29 part files;
- a **2026 rebuild in [SolidCraft](https://solidcraft.io)**: an experiment in
  bringing an old OpenSCAD project into the present with AI. An AI agent
  (Claude) read the OpenSCAD file and built every part again from sketches and
  features, with named parameters, an assembly and a bill of materials. See
  "How the rebuild was made" for what was checked and what was not.

The machine is a working prototype, not a polished kit. Read "Known problems"
before printing.

## What you asked for

| You asked for | Where it is |
|---------------|-------------|
| STL files | `openscad/stl/*.stl`; for the slicer `solidcraft/3mf/*.3mf` are smaller |
| A STEP file | `solidcraft/step/*.step` per part, `solidcraft/assembly.step` for the whole machine |
| The G-code | `gcode/bldc_wiring.py` writes it; see "Winding G-code" |
| The firmware | My 2020 Marlin configuration for a RAMPS board (very old by now); see "Electronics and firmware" |
| A list of materials | [`BOM.md`](BOM.md): printed parts, motors, rods, screws |
| Build instructions | There are none beyond the video and the [project log on Hackaday](https://hackaday.io/project/171256-hi-torque-3d-printed-cheap-robot-actuator/log/179806-stator-wiring-machine). The assembly model shows where every part goes |

Every part is saved in its position on the machine, so turn it flat in the
slicer before printing.

## How it works

The stator sits on a stepper motor with a vertical shaft. A nozzle feeds the
wire and moves on two axes. One turn around a tooth is four moves:

1. The nozzle rises through a slot (Z).
2. The stator turns by one tooth (E).
3. The nozzle comes down through the next slot (Z).
4. The stator turns back.

After each turn the nozzle steps a little along the tooth (X), so the turns lie
side by side in layers. Winding one stator takes about an hour.

| Axis | Motion | Motor in the model |
|------|--------|--------------------|
| E | Stator rotation | NEMA17, 40 mm body |
| Z | Nozzle up and down | NEMA17, 23 mm body, M3x0.5 lead screw |
| X | Nozzle along the tooth | NEMA14, M3x0.5 lead screw |

The model does not label the axes. The motor roles are read from the geometry
(motor positions, captive M3 nuts). The lead screw size and the winding time
are from my replies under the video.

## Electronics and firmware

This part is from my project log and my replies under the video. It was not
checked against the machine for this repository.

- Controller: RAMPS 1.6 with Marlin, driven from Repetier-Host with the
  G-code that `gcode/bldc_wiring.py` writes.
- The firmware is the branch
  [`2.0.x-BLDC`](https://github.com/pavlog/Marlin/tree/2.0.x-BLDC) of my Marlin
  fork. **It is very old**: one commit from June 2020 on top of Marlin
  2.0.5.3, not updated since. It changes the configuration
  only: steps per unit `{ 400, 80, 1600, 200 }` for X, Y, Z, E, a dummy
  temperature sensor, `EXTRUDE_MINTEMP 0` so that E moves without a hot end,
  and `Z_MAX_POS 30`. These values fit this machine: 400 steps per mm is a
  200-step motor on an M3x0.5 screw, and 200 steps per E unit is one unit per
  revolution, which is what the G-code expects.

## What is in this folder

| Path | Content |
|------|---------|
| `original/BLDSWire.scad` | The 2020 OpenSCAD file. Commented-out code was removed; the live code is unchanged |
| `openscad/parts/*.scad` | The same code, one file per printable part (29 files) |
| `openscad/common.scad` | Shared settings, motor mock-ups, the stand outline |
| `openscad/reference_hardware.scad` | Motors and top rods, for reference only |
| `openscad/assembly.scad` | All parts together, the same scene as the original |
| `openscad/stl/*.stl`, `openscad/assembly.png` | Rendered with OpenSCAD 2021.01 |
| `solidcraft/parts/*.sc` | The rebuilt parts, SolidCraft designs with their feature history |
| `solidcraft/step/`, `solidcraft/3mf/` | Each rebuilt part as STEP and 3MF |
| `solidcraft/assembly.sc`, `assembly.step` | The assembly: 29 parts, 3 motors, 2 rods, X and Z sliders |
| `solidcraft/bom.csv`, `bom.json` | The bill of materials SolidCraft writes from the assembly |
| `solidcraft/scripts/*.json`, `assembly.json` | The command scripts that build each part and the assembly |
| `solidcraft/parts.py`, `build.py`, `assembly.py` | The generators of those scripts, and the checks |
| `solidcraft/verification.md` | The result of comparing every rebuilt part with the original |
| `gcode/bldc_wiring.py` | Generator for the winding G-code |
| `tools/render_openscad.py` | Renders the OpenSCAD parts to STL and PNG |
| `BOM.md` | Printed and bought parts, with what is known and what is a guess |
| `LICENSE` | MIT, for this folder |

The 2020 file exactly as I wrote it, with its commented-out experiments, has
been public since 2021 as a
[gist](https://gist.github.com/pavlog/1aa141fedddf47d3e6c4a23104e80dd2).

## From OpenSCAD to SolidCraft

| | 2020 | 2026 |
|---|------|------|
| Source | 1 file, 1307 lines as written (1134 after removing dead code) | 29 parts, one design each |
| Dimensions you can change by name | 5 variables | 102 named parameters |
| How a shape is made | 87 `hull()` calls and boolean operations | 95 sketches and 283 features (slots, outlines, extrusions, cuts) |
| Sketches fully defined | not applicable | all 95 (0 degrees of freedom left) |
| Assembly | every part drawn in place, seven at the origin | components, two slider joints, parts grouped by what moves together |
| Bill of materials | none | written by SolidCraft from the assembly |
| Exchange files | STL | STEP, 3MF, STL |

The five variables of the OpenSCAD file keep their names in SolidCraft:
`bottom`, `bottomAxis`, `topRodsDist`, `bottomRodsDist`, `motorOffset`. Change
one and the parts that use it follow.

How OpenSCAD shapes were translated:

| OpenSCAD | SolidCraft |
|----------|------------|
| `hull()` of two equal cylinders | Slot sketch, extruded |
| `hull()` of several cylinders | Outline of arcs and tangent lines, extruded |
| `cylinder()`, `cube()` inside `difference()` | Cylinder or Box, cut |
| `cylinder(r1=, r2=)` | Cone |
| `cylinder($fn=6)` | Six-sided polygon sketch, extruded |
| `scale()` of a cylinder | Ellipse sketch, extruded |
| `for` loop with `rotate()` | Circular pattern |

### How the rebuild was made

I did not redraw the parts by hand. An AI agent (Claude) did the work in three
steps:

1. It split the OpenSCAD file into parts without changing the code.
2. It wrote a command script for each part (`solidcraft/scripts/`) and ran it
   in SolidCraft's command-line program, which built the designs and the
   STEP and 3MF files.
3. It compared each rebuilt part with the OpenSCAD original.

**What was checked.** Each part was compared in three ways; the numbers are in
[`solidcraft/verification.md`](solidcraft/verification.md).

- Bounding box against the OpenSCAD STL: no difference at 0.0001 mm for all
  29 parts.
- Volume against the OpenSCAD STL: within 0.05 % for all 29 parts. The STL
  draws circles as polygons, which accounts for the difference.
- Random points, tested inside or outside both models: 233,472 points over
  the 29 parts, no disagreement at any of them. The OpenSCAD side of this test
  is `solidcraft/tools/scad_eval.py`, a small reader of the original code, so
  the test does not depend on the rebuild.

**What was not checked.** Nothing was printed from the rebuilt files, and
nothing was measured on the real machine. The rebuild copies the 2020 model,
including its oddities (see "Known problems"). The bought parts in `BOM.md`
are partly guesses and are marked as such. The travel limits of the two
sliders in the assembly are estimates.

## Working with the OpenSCAD files

You need [OpenSCAD](https://openscad.org). One part:

```powershell
openscad -o front_stand.stl openscad/parts/front_stand.scad
```

All parts to `openscad/stl/`, and the assembly picture:

```powershell
python tools/render_openscad.py stl
```

```powershell
python tools/render_openscad.py assembly
```

In `openscad/assembly.scad`, set `park_loose_parts = true` to move the seven
parts that the original draws at the origin into a row beside the machine.

## Working with the SolidCraft files

Open any `solidcraft/parts/*.sc` or `solidcraft/assembly.sc` in SolidCraft. In
the assembly the X carriage and the Z carriage sit on slider joints named
`X axis` and `Z axis`; everything else is grouped with the part it is screwed
to. The assembly links the part files, so keep the two folders together.

To build everything again from the scripts you need SolidCraft's command-line
program `solidcraft-cli`, Python 3 with `numpy`, and the STL files in
`openscad/stl/` for the comparison. Run these from this folder:

```powershell
python solidcraft/build.py
```

```powershell
python solidcraft/assembly.py
```

One part only: `python solidcraft/build.py front_stand`. To try another value
of a parameter without changing any file:

```powershell
solidcraft-cli snapshot --in solidcraft/parts/front_stand.sc --out stand.png --param topRodsDist=38
```

## Winding G-code

`gcode/bldc_wiring.py` needs Python 3 and no extra packages. It takes no
arguments; edit the values at the top of the script, then run it:

```powershell
python gcode/bldc_wiring.py
```

It writes `test.gcode` into the current folder and prints the number of turns
per coil. With the values in the file that is 90 turns in six layers
(23 + 23 + 23 + 4 + 4 + 13), wound on teeth 1, 2, 3 and then 9, 8, 7 of a
12-tooth stator, alternating direction from tooth to tooth.

Main settings:

| Name | Value | Meaning |
|------|-------|---------|
| `numStatorPoles` | 12 | Teeth on the stator |
| `zUpDelta` | 16 | Nozzle stroke through the slot, mm |
| `xIncr` | 0.35 | Step along the tooth per turn, mm |
| `xRotCompensation` | 0.2 | Extra X shift while the stator turns, mm |
| `numTurnsPerLayer` | list | Turns, start position and direction of each layer |
| `wiringDiagramm` | list | Order of teeth and winding direction (`CW`, `CCW`) |

The G-code uses `X` and `Z` in millimetres and `E` in stator revolutions
(30 degrees is `E0.0833`). Set the controller's E steps so that one unit is one
full turn of the stator. The file starts with `G92 X0 Y0 Z0 E0`, so the nozzle
must stand at the start point of the first tooth before the job begins.

## Known problems

These are in the 2020 model and were kept in the rebuild on purpose.

- Seven parts (hub, adapter, two bushings, three rollers) are drawn at the
  origin, on top of each other. The SolidCraft assembly parks them in a row
  beside the machine.
- `z_column`, `z_column_top` and `z_rod_holder_bottom` occupy the same space,
  and `end_bar` overlaps the base plate. Some of these may be earlier versions
  of a part.
- In `x_carriage_plate` the rod holes and nut slots lie below the plate body
  and cut nothing, so the model does not show how the plate rides on the rods.
- The brackets, the nut spacer and the back rod clamp are drawn for one side
  only.
- The nozzle is drawn 20 mm below its screw holes on the head mount.
- The model has no screws, bearings, couplers or electronics. See `BOM.md`
  for what was inferred.

## Licence

[MIT](LICENSE). It covers this folder, the stator winder project, and nothing
else in the repository. Use it, change it, sell prints of it; keep the
copyright line.
