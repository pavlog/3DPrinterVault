// End bar (purpose not confirmed)
// 4 mm bar with three M3 holes at the front end of the base. Overlaps the
// base plate in the original model.
//
// Copied line for line from original/BLDSWire.scad, lines 475-486.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module end_bar()
{
difference()
{
hull()
{
translate([-50,-bottomRodsDist,-50]) cylinder(d=10,h=4);
translate([-50,bottomRodsDist,-50]) cylinder(d=10,h=4);

}
translate([-50,-bottomRodsDist,-50]) cylinder(d=3,h=4);
translate([-50,bottomRodsDist,-50]) cylinder(d=3,h=4);
translate([-50,0,-50]) cylinder(d=3,h=4);
}
}

end_bar();
