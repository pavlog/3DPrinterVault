// Shared settings, motor mock-ups, frame dimensions and the stand outline.
// Copied line for line from original/BLDSWire.scad, lines 1-102.

$fn = $preview ? 16 : 128;

module nema17(h=23)
{
  translate([-42/2,-42/2,0]) cube([42,42,h]);
  #translate([0,0,h]) cylinder(d=5,h=24);
}

module nema14(h=34)
{
  translate([-35/2,-35/2,0]) cube([35,35,h]);
  translate([0,0,h]) cylinder(d=5,h=24);
}

module nema14_g(h=34)
{
  translate([-35/2,-35/2,0]) cube([35,35,h]);
  translate([0,0,h+33]) cylinder(d=6,h=24);
  translate([0,0,h]) cylinder(d=32,h=33);
}

bottom = 40;
bottomAxis = 27.5;
topRodsDist = 30;
bottomRodsDist = 35;
motorOffset = 10;
module standShape()
{
  difference()
  {
union()
{

translate([0,bottomRodsDist-5,-bottom-5]) cube([5,10,10]);
translate([0,-(bottomRodsDist+5),-bottom-5]) cube([5,10,10]);

translate([0,topRodsDist,0]) rotate([0,90,0]) cylinder(d=10,h=10);

translate([0,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=10,h=10);
hull()
{
translate([0,topRodsDist,0]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=10,h=5);
}
hull()
{
translate([0,bottomRodsDist,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,-bottomRodsDist,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
}

hull()
{
translate([0,topRodsDist,0]) rotate([0,90,0]) cylinder(d=6,h=5);
translate([0,-bottomRodsDist,-bottom]) rotate([0,90,0]) cylinder(d=6,h=5);
}
hull()
{
translate([0,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=6,h=5);
translate([0,bottomRodsDist,-bottom]) rotate([0,90,0]) cylinder(d=6,h=5);
}

hull()
{
translate([0,0,-20]) rotate([0,90,0]) cylinder(d=6,h=5);
translate([0,0,-bottom]) rotate([0,90,0]) cylinder(d=6,h=5);
}

    hull()
 {
translate([0,-(topRodsDist+1),0]) rotate([0,90,0]) cylinder(d=8,h=5);
translate([0,-(42/2+4)-motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

    hull()
 {
translate([0,-(42/2+4)-motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,-(42/2+4)-motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

    hull()
 {
translate([0,(42/2+4)+motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,(42/2+4)+motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

    hull()
 {
translate([0,(topRodsDist+1),0]) rotate([0,90,0]) cylinder(d=8,h=5);
translate([0,(42/2+4)+motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

}
translate([-2,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.2,h=20);
translate([-2,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.2,h=20);
translate([-1,bottomRodsDist,-bottom]) rotate([0,90,0]) cylinder(d=3,h=15);
translate([-1,-bottomRodsDist,-bottom]) rotate([0,90,0]) cylinder(d=3,h=15);

translate([6,-(42/2+4)-motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);

translate([6,42/2+4+motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);

}}
