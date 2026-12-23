// X nut holder
// Bar under the X carriage plate with a captive M3 nut on the spindle axis.
//
// Copied line for line from original/BLDSWire.scad, lines 888-923.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module x_nut_holder()
{
difference()
{
  union()
  {
hull()
{
translate([10,-bottomRodsDist+15,-30+2.5]) rotate([0,90,0]) cylinder(d=10,h=25);
translate([10,-(-bottomRodsDist+15),-30+2.5]) rotate([0,90,0]) cylinder(d=10,h=25);
};

hull()
{
translate([10+7,-bottomRodsDist+5,-30+2.5]) rotate([0,90,0]) cylinder(d=10,h=30-7);
translate([10+7,-(-bottomRodsDist+5),-30+2.5]) rotate([0,90,0]) cylinder(d=10,h=30-7);
};
}

translate([10+7,-bottomRodsDist+5,-30+2.5]) rotate([0,90,0]) cylinder(d=3.4,h=40);
translate([10+7,-(-bottomRodsDist+5),-30+2.5]) rotate([0,90,0]) cylinder(d=3.4,h=40);

translate([10+7,-bottomRodsDist+5,-30+2.5]) rotate([0,90,0]) cylinder(r1=6.2/2,r2=3.2/2,h=1.6);
translate([10+7,-(-bottomRodsDist+5),-30+2.5]) rotate([0,90,0]) cylinder(r1=6.2/2,r2=3.2/2,h=1.6);

translate([10+2,0,-30+2.5]) rotate([0,90,0]) rotate([0,0,30]) cylinder(d=6.28+0.8,h=22,$fn=6);
translate([10+2.5+0.25,0,-30+2.5]) rotate([0,90,0]) cylinder(d=3.3,h=10);
translate([10+2.5+0.25+20.25+1.25,0,-30+2.5]) rotate([0,90,0]) cylinder(d=3.3,h=5);
translate([10-1,0,-30+2.5]) rotate([0,90,0]) cylinder(d=3.3,h=2+1-0.25);

translate([10+25/2-25-5+2,-70/2,-30+2.5-10]) cube([30,70,20]);

translate([10+25,0,-30+2.5]) rotate([0,90,0]) cylinder(d=45,h=20);

translate([10+5+17,-bottomRodsDist+9,-35]) cylinder(d=3.3,h=45);
translate([10+5+17,-(-bottomRodsDist+9),-35]) cylinder(d=3.3,h=45);

}
}

x_nut_holder();
