# Check of the SolidCraft rebuild against the OpenSCAD original

Written by `solidcraft/build.py`. Each part is compared in the machine's own
coordinates, so a part that is in the wrong place fails as well.

- **Box**: largest difference between the bounding boxes of the SolidCraft body
  and of the OpenSCAD STL, in mm.
- **Volume**: SolidCraft volume against the STL. OpenSCAD draws circles as
  128-sided polygons, so its volumes come out up to 0.05 % smaller on round
  bodies and larger on round holes.
- **Points**: random points in and around the part, classified inside or
  outside by SolidCraft and by `tools/scad_eval.py` from the OpenSCAD source.
  "Differ" counts the points where the two disagree.
- **Sketch dof**: remaining degrees of freedom of each sketch (0 = fully defined).

| Part | Features | Parameters | Sketch dof | Box, mm | Volume, mm3 | vs STL | Points | Inside | Differ |
|---|---|---|---|---|---|---|---|---|---|
| `x_nut_spacer` | 1 | 10 | all 0 | 0.0000 | 2624.8 | +0.019 % | 6144 | 4556 | 0 |
| `wire_roller_11` | 3 | 4 | none | 0.0000 | 336.7 | +0.040 % | 6144 | 2394 | 0 |
| `wire_roller_17` | 3 | 4 | none | 0.0000 | 1081.2 | +0.040 % | 6144 | 3306 | 0 |
| `wire_roller_20` | 3 | 4 | none | 0.0000 | 1565.0 | +0.040 % | 6144 | 3471 | 0 |
| `cone_bushing` | 3 | 5 | none | 0.0000 | 4118.9 | +0.040 % | 6144 | 1232 | 0 |
| `hex_bushing` | 3 | 5 | all 0 | 0.0000 | 6728.0 | +0.003 % | 6144 | 2690 | 0 |
| `end_bar` | 1 | 6 | all 0 | 0.0000 | 3029.3 | +0.003 % | 6144 | 4734 | 0 |
| `z_column` | 5 | 11 | all 0 | 0.0000 | 14550.4 | +0.010 % | 6144 | 3656 | 0 |
| `z_column_top` | 6 | 12 | all 0 | 0.0000 | 5646.2 | +0.005 % | 6144 | 2711 | 0 |
| `z_column_cap` | 11 | 13 | all 0 | 0.0000 | 3660.6 | +0.006 % | 6144 | 3094 | 0 |
| `z_rod_holder_bottom` | 10 | 13 | all 0 | 0.0000 | 5698.0 | +0.005 % | 6144 | 2954 | 0 |
| `z_rod_holder_top` | 10 | 14 | all 0 | 0.0000 | 5682.3 | +0.005 % | 6144 | 2953 | 0 |
| `back_rod_clamp` | 3 | 8 | all 0 | 0.0000 | 1982.7 | +0.029 % | 6144 | 3062 | 0 |
| `end_plate` | 1 | 5 | all 0 | 0.0000 | 2704.0 | +0.003 % | 6144 | 4531 | 0 |
| `front_rod_clamp` | 6 | 8 | all 0 | 0.0000 | 968.0 | +0.007 % | 6144 | 3242 | 0 |
| `x_nut_holder` | 10 | 10 | all 0 | 0.0000 | 7517.8 | -0.002 % | 6144 | 2091 | 0 |
| `front_stand_bracket` | 9 | 8 | all 0 | 0.0000 | 5306.8 | +0.002 % | 6144 | 2515 | 0 |
| `back_stand_bracket` | 9 | 8 | all 0 | 0.0000 | 5506.8 | +0.002 % | 6144 | 2457 | 0 |
| `stator_hub` | 10 | 9 | all 0 | 0.0000 | 12476.9 | +0.031 % | 6144 | 3617 | 0 |
| `stator_adapter` | 15 | 12 | all 0 | 0.0000 | 10301.8 | +0.046 % | 6144 | 2145 | 0 |
| `stator_motor_mount` | 11 | 9 | all 0 | 0.0000 | 13334.7 | -0.004 % | 6144 | 2361 | 0 |
| `base_plate` | 38 | 9 | all 0 | 0.0000 | 47304.9 | +0.000 % | 24576 | 14523 | 0 |
| `front_stand` | 28 | 16 | all 0 | 0.0000 | 16243.5 | +0.004 % | 24576 | 9103 | 0 |
| `back_stand` | 25 | 14 | all 0 | 0.0000 | 14406.0 | -0.003 % | 24576 | 8154 | 0 |
| `x_carriage_plate` | 15 | 10 | none | 0.0000 | 13359.5 | -0.007 % | 6144 | 3405 | 0 |
| `z_carriage` | 15 | 10 | all 0 | 0.0000 | 3826.4 | +0.005 % | 6144 | 3793 | 0 |
| `head_mount` | 17 | 8 | all 0 | 0.0000 | 7621.2 | -0.001 % | 6144 | 2238 | 0 |
| `wire_liner` | 6 | 8 | all 0 | 0.0000 | 3137.3 | +0.002 % | 6144 | 2359 | 0 |
| `nozzle` | 6 | 7 | all 0 | 0.0000 | 2596.3 | -0.004 % | 6144 | 2781 | 0 |
