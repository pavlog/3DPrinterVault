// BLDC stator winding machine: all parts together.
//
// With the default settings this file draws the same scene as
// original/BLDSWire.scad: every part sits where the original put it, in the
// same order. Seven small parts are drawn at the origin in the original and
// overlap each other there; set park_loose_parts = true to move them into a
// row beside the machine.

include <common.scad>

use <reference_hardware.scad>
use <parts/front_stand.scad>
use <parts/back_stand.scad>
use <parts/base_plate.scad>
use <parts/back_rod_clamp.scad>
use <parts/front_stand_bracket.scad>
use <parts/back_stand_bracket.scad>
use <parts/stator_motor_mount.scad>
use <parts/end_plate.scad>
use <parts/end_bar.scad>
use <parts/cone_bushing.scad>
use <parts/hex_bushing.scad>
use <parts/front_rod_clamp.scad>
use <parts/x_carriage_plate.scad>
use <parts/z_rod_holder_bottom.scad>
use <parts/z_carriage.scad>
use <parts/head_mount.scad>
use <parts/wire_liner.scad>
use <parts/nozzle.scad>
use <parts/z_column.scad>
use <parts/z_column_top.scad>
use <parts/x_nut_holder.scad>
use <parts/x_nut_spacer.scad>
use <parts/z_column_cap.scad>
use <parts/z_rod_holder_top.scad>
use <parts/stator_hub.scad>
use <parts/stator_adapter.scad>
use <parts/wire_roller_11.scad>
use <parts/wire_roller_20.scad>
use <parts/wire_roller_17.scad>

// Motors and top rods (bought parts, not printed).
show_reference_hardware = true;

// false: loose parts stay at the origin, as in the original file.
// true:  loose parts are moved into a row at y = -90.
park_loose_parts = false;

module loose(slot)
{
  if (park_loose_parts)
    translate([-50 + 45*slot, -90, -50]) children();
  else
    children();
}

if (show_reference_hardware) reference_hardware();

front_stand();
back_stand();
base_plate();
back_rod_clamp();
front_stand_bracket();
back_stand_bracket();
stator_motor_mount();
end_plate();
end_bar();
loose(0) cone_bushing();
loose(1) hex_bushing();
front_rod_clamp();
x_carriage_plate();
z_rod_holder_bottom();
z_carriage();
head_mount();
wire_liner();
nozzle();
z_column();
z_column_top();
x_nut_holder();
x_nut_spacer();
z_column_cap();
z_rod_holder_top();
loose(2) stator_hub();
loose(3) stator_adapter();
loose(4) wire_roller_11();
loose(5) wire_roller_20();
loose(6) wire_roller_17();
