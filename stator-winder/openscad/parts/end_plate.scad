// End plate (purpose not confirmed)
// Thin 3 mm plate at the front end of the base.
//
// Copied line for line from original/BLDSWire.scad, lines 462-473.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module end_plate()
{
difference()
{
hull()
{
translate([-50,-bottomRodsDist,-50]) rotate([0,90,0]) cylinder(d=8,h=3);
translate([-50,bottomRodsDist,-50]) rotate([0,90,0]) cylinder(d=8,h=3);
translate([-50,-bottomRodsDist+5,-50+5]) rotate([0,90,0]) cylinder(d=7,h=3);
translate([-50,bottomRodsDist-5,-50+5]) rotate([0,90,0]) cylinder(d=7,h=3);
}
translate([-50,-bottomRodsDist,-50]) rotate([0,90,0]) cylinder(d=3,h=3);
translate([-50,bottomRodsDist,-50]) rotate([0,90,0]) cylinder(d=3,h=3);
}
}

end_plate();
