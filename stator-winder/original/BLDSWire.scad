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

translate([32,0,-20+3]) nema17();
translate([156-30,0,-bottomAxis]) rotate([0,-90,0]) nema14();
color("green") translate([-21,-motorOffset,-45]) nema17(h=39.72);
translate([-35,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);
translate([-35,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);

difference()
{
  union()
 {

standShape();

    hull()
 {
translate([0,42/2+4-motorOffset,-10]) rotate([0,90,0]) cylinder(d=8,h=5);
translate([0,42/2+4-motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=8,h=5);
 }

    hull()
 {
translate([0,-(42/2+4)-motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,-(42/2+4)-motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

    hull()
 {
translate([0,-(42/2+4)+motorOffset,-10]) rotate([0,90,0]) cylinder(d=8,h=5);
translate([0,-(42/2+4)+motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=8,h=5);
 }

    hull()
 {
translate([0,(42/2+4)+motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,(42/2+4)+motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

hull()
  {
    translate([0,0,-bottomAxis]) rotate([0,90,0]) cylinder(d=16,h=10);

    }

 }

 translate([-35,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);
translate([-35,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);

translate([-1,0,-bottomAxis]) rotate([0,90,0]) cylinder(d=10.2,h=9.1);
translate([8,0,-bottomAxis]) rotate([0,90,0]) cylinder(r1=10/2,r2=9/2,h=2.1);

#translate([6,42/2+4-motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,42/2+4-motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);

#translate([6,-(42/2+4)-motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,-(42/2+4)-motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);

#translate([6,-(42/2+4)+motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,-(42/2+4)+motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);

#translate([6,42/2+4+motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,42/2+4+motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);
}

// back stand
color("green") translate([122-30,0,0]) difference()
{
  union()
  {
 rotate([0,0,180]) standShape();
  translate([0,0,-bottomAxis]) hull()
  {
   #translate([0,26/2,26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
   #translate([0,-26/2,26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
   #translate([0,26/2,-26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
   #translate([0,-26/2,-26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
  }
}
  translate([0,0,-bottomAxis])
  {
   translate([1,26/2,26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);
   translate([1,-26/2,26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);
   translate([1,26/2,-26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);
   translate([1,-26/2,-26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);

   translate([1,0,0]) rotate([0,-90,0]) cylinder(d=22.2,h=10);

  }
}

difference()
{
  union()
  {

hull()
{
translate([-45-2.5,35,-bottom-5-5]) cylinder(d=5,h=5);
translate([-45-2.5,-35,-bottom-5-5]) cylinder(d=5,h=5);
}

// center
hull()
{
translate([5,0,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-5-35,0,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([0,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-35,-35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-0,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-35,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-45,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([155-35,-35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-45,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([155-35,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-10,-35,-bottom-5-5]) cylinder(d=5,h=5);
translate([-10,35,-bottom-5-5]) cylinder(d=5,h=5);
}

hull()
{
translate([-35,-35,-bottom-5-5]) cylinder(d=5,h=5);
translate([-35,35,-bottom-5-5]) cylinder(d=5,h=5);
}

hull()
{
translate([5,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([5,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([10,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([10,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([40+7/2,-35,-bottom-5-5]) cylinder(d=7,h=5);
translate([40+7/2,35,-bottom-5-5]) cylinder(d=7,h=5);
}

hull()
{
translate([122,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122,35,-bottom-5-5]) cylinder(d=10,h=5);
}

translate([-30,0,0]) hull()
{
translate([122-5,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-5,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-10,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-10,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([122-17,-35,-bottom-5-5]) cylinder(d=5,h=5);
translate([122-17,35,-bottom-5-5]) cylinder(d=5,h=5);
}

hull()
{
translate([-45,0,-bottom-5-5]) cylinder(d=5,h=5);
translate([155-35,0,-bottom-5-5]) cylinder(d=5,h=5);
}

}

#translate([5+5,0,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,bottomRodsDist-6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,-bottomRodsDist+6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([45-1.5,-bottomRodsDist,-bottom-10-1]) cylinder(d=3,h=10);
#translate([45-1.5,+bottomRodsDist,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,0,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,-bottomRodsDist+6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([45-1.5,-bottomRodsDist,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([45-1.5,+bottomRodsDist,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

translate([77-5,0,0])
{

#translate([5+5,0,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,bottomRodsDist-6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,-bottomRodsDist+6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,0,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,-bottomRodsDist+6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

}

}

// back clamp
color("red") translate([122-30+10,0,0]) difference()
{
  hull()
  {
translate([0,topRodsDist,0]) rotate([0,90,0]) cylinder(d=10,h=12);
translate([0,42/2+4+motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=12);
  }

translate([-2,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.4,h=20);
translate([-2,42/2+4+motorOffset,-10]) rotate([0,90,0]) cylinder(d=3,h=20);

  hull()
  {
translate([0,topRodsDist,0]) rotate([0,90,0]) cylinder(d=0.5,h=12);
translate([0,42/2+4+motorOffset,-10]) rotate([0,90,0]) cylinder(d=0.1,h=12);
  }

#translate([6,topRodsDist-6,-7]) rotate([-65,0,0]) cylinder(d=3,h=20);
}

translate([0,0,0]) difference()
{
  union()
  {
    translate([0,0,-bottomAxis])
  {
   #translate([5,30/2,-12.5]) rotate([0,90,0]) cylinder(d=10,h=10);
  }
translate([5,bottomRodsDist-3-10-5-2.5,-bottom-5]) cube([10,25,10]);
    hull()
    {
translate([5,bottomRodsDist-5,-bottom-5]) cube([10,10,10]);
translate([5,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=10,h=10);
  }

  }
translate([5-1,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=3,h=12);

translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(d=3,h=20);
translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(d=3,h=30);
translate([5+5,bottomRodsDist-6,-bottom+5-0.1]) cylinder(d=7,h=10);

    translate([0,0,-bottom])
  {
   #translate([1,30/2,0]) rotate([0,90,0]) cylinder(d=3,h=30);
  }
   translate([-5,bottomRodsDist,-bottomAxis-12.5]) rotate([0,90,0]) cylinder(d=3,h=30);

}

translate([72,0,0]) difference()
{
  union()
  {
    translate([0,0,-bottomAxis])
  {
   translate([5,26/2,-12.5]) rotate([0,90,0]) cylinder(d=10,h=10);
  }
translate([5,bottomRodsDist-5-10-5-2.5,-bottom-5]) cube([10,27.5,10]);
    hull()
    {
translate([5,bottomRodsDist-5,-bottom-5]) cube([10,10,10]);
#translate([5,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=10,h=10);
  }

  }
#translate([5-1,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=3,h=12);

translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(d=3,h=20);
translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(d=3,h=30);
translate([5+5,bottomRodsDist-6,-bottom+5-0.1]) cylinder(d=7,h=10);

    translate([0,0,-bottomAxis])
  {
   #translate([1,26/2,-26/2]) rotate([0,90,0]) cylinder(d=3,h=30);
  }
   #translate([-5,bottomRodsDist,-bottomAxis-12.5]) rotate([0,90,0]) cylinder(d=3,h=30);

}

color("orange") translate([0,0,0]) difference()
{
  union()
  {
hull()
{
translate([0,-bottomRodsDist-5,-10-4]) rotate([0,-90,0]) cube([8+3,8.5,45]);
translate([-45,-bottomRodsDist-0.75,-10-4]) cylinder(d=8.5,h=8+3);
translate([-45,-bottomRodsDist-0.75+51,-10-4]) cylinder(d=8.5,h=8+3);
translate([0,-bottomRodsDist-5+51,-10-4]) rotate([0,-90,0]) cube([8+3,8.5,45]);
}
}

difference()
{
translate([-42.3,-bottomRodsDist-5+8.8,-10-4-1-10+3-2.5]) cube([42.3,42.3,20]);
translate([-42.3,-bottomRodsDist-5+8-2,-10-4-1]) rotate([0,0,45]) cube([4,4,21]);
translate([-42.3,-bottomRodsDist-5+8-2+42.3,-10-4-1]) rotate([0,0,45]) cube([4,4,21]);
}

translate([-42.3/2+31/2,-bottomRodsDist-5+8.8+42.5/2+31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);
translate([-42.3/2-31/2,-bottomRodsDist-5+8.8+42.5/2+31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);

translate([-42.3/2+31/2,-bottomRodsDist-5+8.8+42.5/2-31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);
translate([-42.3/2-31/2,-bottomRodsDist-5+8.8+42.5/2-31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);

translate([-42.3/2,-bottomRodsDist-5+8.8+42.5/2,-10-4-1-10+3-2.5]) cylinder(d=31,h=30);

#translate([5,-bottomRodsDist,-10]) rotate([0,-90,0]) cylinder(d=3,h=35);
hull()
{
#translate([5-10,-bottomRodsDist,-10-0.5]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
#translate([5-10,-bottomRodsDist,-10+10]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
}
translate([0,50,0])
{
  #translate([5,-bottomRodsDist,-10]) rotate([0,-90,0]) cylinder(d=3,h=35);
 hull()
{
#translate([5-10,-bottomRodsDist,-10-0.5]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
#translate([5-10,-bottomRodsDist,-10+10]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
}
}

}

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

difference()
{
  union()
  {
cylinder(r1=22/2,r2=10/2,h=10);
    cylinder(d=10,h=40);

  }
cylinder(d=3.3,h=50);
}

difference()
{
  union()
  {
cylinder(r1=22/2,r2=22/2,h=2);
    cylinder(d=18.5,h=30,$fn=6);

  }
cylinder(d=3.3,h=50);
}

color("red") translate([0,0,0]) difference()
{
  union()
  {
    translate([-12,-bottomRodsDist+5,-3]) cube([12,10+4-6,8]);
    translate([0,-bottomRodsDist+5,0]) rotate([0,-90,0]) cylinder(d=10,h=12);
}

translate([-42.3/2+31/2,-bottomRodsDist-5+8.8+42.5/2-31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);

translate([10,-bottomRodsDist+5,0]) rotate([0,-90,0]) cylinder(d=3.17+0.3,h=30);
hull()
{
translate([10,-bottomRodsDist+5,0]) rotate([0,-90,0]) cylinder(d=0.5,h=30);
translate([10,-bottomRodsDist+15,0]) rotate([0,-90,0]) cylinder(d=0.5,h=30);
}

hull()
{
translate([10,-bottomRodsDist,-5]) rotate([0,-90,0]) cylinder(d=4,h=30);
translate([10,-bottomRodsDist+15,-5]) rotate([0,-90,0]) cylinder(d=4,h=30);
}

}

difference()
{

hull()
{
translate([11,-topRodsDist-5,6]) cube([42,(topRodsDist+5)*2,4]);
translate([11,-topRodsDist-5,6-3.5]) cube([42,(topRodsDist+5)*2,4]);
}

translate([10,-43.5/2,5-20+1]) cube([503,43.5,20]);
translate([11+42/2,0,0]) cylinder(d=23,h=10+1);

translate([11+42/2-21+5,0,0]) cylinder(d=3.175+0.4,h=120);
translate([11+42/2+21-5,0,0]) cylinder(d=3.175+0.4,h=120);

translate([11+42/2-31/2,31/2,0]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,31/2,0]) cylinder(d=3.4,h=20);

translate([11+42/2-31/2,-31/2,0]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,-31/2,0]) cylinder(d=3.4,h=20);

translate([11+42/2-31/2,topRodsDist-4,-7]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,topRodsDist-3,-7]) cylinder(d=3.4,h=20);
translate([11+42/2,topRodsDist-4,-7]) cylinder(d=3.4,h=20);

translate([11+42/2-31/2,-topRodsDist+4,-7]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,-topRodsDist+4,-7]) cylinder(d=3.4,h=20);
translate([11+42/2,-topRodsDist+4,-7]) cylinder(d=3.4,h=20);

#translate([11-1,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.5,h=42+2);
#translate([11-1,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.5,h=42+2);

hull()
{
#translate([11+42/2,topRodsDist-4+0.5,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
#translate([11+42/2,topRodsDist-10,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
}

hull()
{
#translate([11+42/2,-topRodsDist+4-0.5,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
#translate([11+42/2,-topRodsDist+10,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
}

translate([11,-topRodsDist,1]) cube([42,(topRodsDist)*2,0.5]);

}

translate([0,0,0]) difference()
{
union()
{
hull()
{
#translate([11+42/2-21+5,0,9]) cylinder(d=10,h=10);
#translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=10);
}

hull()
{
#translate([11+42/2+21-5,0,9]) cylinder(d=10,h=10);

#translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=10);
}

hull()
{
#translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=10);
#translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=10);
}
}

#translate([11+42/2-21+5,0,9]) cylinder(d=3.175+0.3,h=11);
#translate([11+42/2-21+5,31/2,9]) cylinder(d=3.2,h=11);
#translate([11+42/2+21-5,0,9]) cylinder(d=3.175+0.3,h=11);
#translate([11+42/2+21-5,31/2,9]) cylinder(d=3.2,h=11);

#translate([11+42/2-21,4,9+5]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=50);

#translate([11+42/2-21+4.65,0,9]) cube([0.75,8,10]);

#translate([11+42/2+21-5.35,0,9]) cube([0.75,8,10]);

}

// z carret
union()
{

translate([0,0,20]) difference()
{
  hhhh = 30/2;
union()
{
hull()
{
translate([11+42/2-21+5,0,9]) cylinder(d=9,h=hhhh);
#translate([11+42/2-21+5+6,3,9]) cylinder(d=3,h=hhhh);
#translate([11+42/2-21+5+6,-3,9]) cylinder(d=3,h=hhhh);
}
hull()
{
translate([11+42/2+21-5,0,9]) cylinder(d=9,h=hhhh);
translate([11+42/2+21-5-6,3,9]) cylinder(d=3,h=hhhh);
translate([11+42/2+21-5-6,-3,9]) cylinder(d=3,h=hhhh);
}
hull()
{
translate([11+42/2-21+5,0,9]) cylinder(d=5.45,h=hhhh);
translate([11+42/2+21-5,0,9]) cylinder(d=5.45,h=hhhh);

translate([11+42/2-21+5,3,9]) cylinder(d=3,h=hhhh);
translate([11+42/2+21-5,3,9]) cylinder(d=3,h=hhhh);

}
}

#translate([11+42/2-21+5,0,9]) cylinder(d=3.175+0.3,h=45);
#translate([11+42/2+21-5,0,9]) cylinder(d=3.175+0.3,h=45);

hull()
{
translate([11+42/2-21+5,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2-21+5+7,-1.2,9]) cylinder(d=0.5,h=40);
}
hull()
{
translate([11+42/2-21+5+7,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2-21+5+7+1,-3.2,9]) cylinder(d=0.5,h=40);
}

hull()
{
translate([11+42/2+21-5,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2+21-5-7,-1.2,9]) cylinder(d=0.5,h=40);
}
hull()
{
translate([11+42/2+21-5-7,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2+21-5-7-1,-3.2,9]) cylinder(d=0.5,h=40);
}

#translate([11+42/2,0,9+5]) cylinder(d=6.28+0.5,h=20,$fn=6);
#translate([11+42/2,0,9-1]) cylinder(d=3.2,h=50);

#translate([11+42/2-5,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);
#translate([11+42/2+5,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);
#translate([11+42/2-21/2-5+4,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);
#translate([11+42/2+21/2+5-4,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);

}

// head mound
color("blue") translate([0,0,20]) difference()
{
  hhhh = 30;
union()
{
hull()
{
#translate([11+42/2-21+5+6+5-2,-4,9]) cylinder(d=3,h=hhhh);
#translate([11+42/2-21+5+6+5-2+14,-4,9]) cylinder(d=3,h=hhhh);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2+30-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-3,-4-2-0.5+2,9+2+30-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-3-25+4,-4-2-0.5+2,9+2+30-4-25]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2+20-4+10]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
#translate([11+42/2-21+5+6+5-2-5-5,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-3-25+4,-4-2-0.5+2,9+2+30-4-25]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-2-10,-4-2-0.5+2,9+2-20]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-3-25+4,-4-2-0.5+2,9+2-20]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
#translate([11+42/2-21+5+6+5-2-5-5+7,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-2-5-5,-4-2-0.5+2,9+2-7]) rotate([90,0,0]) cylinder(d=4,h=4);
}

}

#translate([11+42/2-5,5,9+8]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8]) rotate([90,0,0]) cylinder(d=3.4,h=20);

#translate([11+42/2-5,5,9+8+15]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8+15]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5,5,9+8+14]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8+14]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5,5,9+8+16]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8+16]) rotate([90,0,0]) cylinder(d=3.4,h=20);

translate([11+42/2-5-20+2,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=20);
translate([11+42/2-5-20+2,5,9+8-11-12]) rotate([90,0,0]) cylinder(d=3.4,h=20);

#translate([11+42/2-5-17.5+47,5,9+8-3]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5-17.5+47,5,9+8-3+10]) rotate([90,0,0]) cylinder(d=3.4,h=20);

}
}

// wire liner
translate([0,0,20]) difference()
{
  hhhh = 30;
union()
{

hull()
{
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+4]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+4,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+4]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10+27+10+12,-4-2-0.5+2-4,9+2+10]) rotate([90,0,0]) cylinder(d=4,h=9);
translate([11+42/2-21+5+6+5-2-10+27+10+12,-4-2-0.5+2-4,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=9);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2-4,9+2]) rotate([90,0,0]) cylinder(d=4,h=9);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2-4,9+2+20-10-8]) rotate([90,0,0]) cylinder(d=4,h=9);
}

}

#translate([11+42/2-5-17.5+47,5,9+8-3]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5-17.5+47,5,9+8-3+10]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5-17.5+47,5-13.5,9+8-3+10]) rotate([90,0,0]) cylinder(d=12,h=9);

#translate([11+42/2-5-17.5+47+17-12,5-16-4,9+20]) rotate([0,90+45,0]) cylinder(d=2.4,h=30);
}

// nozzle
difference()
{
  union()
  {
  hull()
  {
#translate([11+42/2-5-20+2-12,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=5);
#translate([11+42/2-5-20+2-12,5,9+8-11-11]) rotate([90,0,0]) cylinder(d=3.4,h=5);
#translate([11+42/2-5-20+2+11,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=5);
#translate([11+42/2-5-20+2+11,5,9+8-11-12]) rotate([90,0,0]) cylinder(d=3.4,h=5);
    #translate([11+42/2-5-20+2,5,9+8-11+5]) rotate([90,0,0]) cylinder(d=6,h=5);
#translate([11+42/2-5-20+2,5,9+8-11-12-5]) rotate([90,0,0]) cylinder(d=6,h=5);
  }
  hull()
  {
    #translate([11+42/2-5-30-1-10,5-2,9+8-11-6-3-3]) cube([10,2,6]);
  }
}

#translate([11+42/2-5-20+2-12-1.8,5,9+8-11-11-5])  rotate([90,0,0]) scale([2,1,1]) cylinder(d=8,h=5);

translate([11+42/2-5-20+2,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=20);
translate([11+42/2-5-20+2,5,9+8-11-12]) rotate([90,0,0]) cylinder(d=3.4,h=20);

#translate([11+42/2-5-20+2+20,5-1,9+8-11-6-3]) rotate([0,-90,0]) cylinder(d=2.4,h=50);
}

difference()
{
  hhh = 35;
union()
{
hull()
{
translate([11+42/2-21+5,10,9]) cylinder(d=10,h=hhh);
translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=hhh);
}

hull()
{
translate([11+42/2+21-5,10,9]) cylinder(d=10,h=hhh);

translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=hhh);
}

hull()
{
#translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=hhh);
#translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=hhh);
}
}

#translate([11+42/2-21+5,31/2,9]) cylinder(d=3.2,h=50);
#translate([11+42/2+21-5,31/2,9]) cylinder(d=3.2,h=50);

}

// top
difference()
{
  hhh = 36;
union()
{
hull()
{
translate([11+42/2-21+5,10,9]) cylinder(d=10,h=hhh/2);
translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=hhh/2);
}

hull()
{
translate([11+42/2+21-5,10,9]) cylinder(d=10,h=hhh/2);

translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=hhh/2);
}

hull()
{
#translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=hhh/2);
#translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=hhh/2);
}
}

#translate([11+42/2-21+5,10,5]) cylinder(d=3.4,h=50);
#translate([11+42/2+21-5,10,5]) cylinder(d=3.4,h=50);

hull()
{
#translate([11+42/2,31/2+5.5,9+10+3]) rotate([90,0,0]) cylinder(d=20,h=hhh);
#translate([11+42/2,31/2+5.5,9+25]) rotate([90,0,0]) cylinder(d=20,h=hhh);
}

}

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

difference()
{
hull()
{
translate([10+5+17,-bottomRodsDist+9,-35+12.5]) cylinder(d=10,h=17.5);
translate([10+5+17-8,-bottomRodsDist+9,-35+12.5]) cylinder(d=10,h=17.5);
}
translate([10+5+17,-bottomRodsDist+9,-35+12.5]) cylinder(d=3.3,h=17.5);
}

translate([0,0,50]) difference()
{
  hhh = 10;
union()
{
hull()
{
translate([11+42/2-21+5,10,9]) cylinder(d=10,h=hhh);
translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=hhh);
}

hull()
{
translate([11+42/2+21-5,10,9]) cylinder(d=10,h=hhh);

translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=hhh);
}

hull()
{
translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=hhh);
translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=hhh);
}
}

#translate([11+42/2-21+5,31/2,9]) cylinder(d=3.2,h=50);
#translate([11+42/2+21-5,31/2,9]) cylinder(d=3.2,h=50);

#translate([11+42/2-21+5,31/2,20-4.5]) cylinder(d=6.5,h=4);
#translate([11+42/2+21-5,31/2,20-4.5]) cylinder(d=6.5,h=4);

#translate([11+42/2-21+5,10,20-4.5-10+3]) cylinder(d=6.5,h=4);
#translate([11+42/2+21-5,10,20-4.5-10+3]) cylinder(d=6.5,h=4);

#translate([11+42/2-21+5,10,20-4.5-10+3+4.25]) cylinder(d=3,h=10);
#translate([11+42/2+21-5,10,20-4.5-10+3+4.25]) cylinder(d=3,h=10);
}

translate([0,0,70]) difference()
{
union()
{
hull()
{
#translate([11+42/2-21+5,0,9]) cylinder(d=10,h=10);
#translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=10);
}

hull()
{
#translate([11+42/2+21-5,0,9]) cylinder(d=10,h=10);

#translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=10);
}

hull()
{
#translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=10);
#translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=10);
}
}

#translate([11+42/2-21+5,0,9]) cylinder(d=3.175+0.3,h=11);
#translate([11+42/2-21+5,10,9]) cylinder(d=3.3,h=11);
#translate([11+42/2+21-5,10,9]) cylinder(d=3.175+0.3,h=11);
#translate([11+42/2+21-5,0,9]) cylinder(d=3.3,h=11);

#translate([11+42/2-21,4,9+5]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=50);

#translate([11+42/2-21+4.65,0,9]) cube([0.75,10,10]);

#translate([11+42/2+21-5.35,0,9]) cube([0.75,10,10]);

}

difference()
{
  union()
  {
cylinder(d=29,h=24-8);
    translate([-20/2,-20/2,24-8]) cube([20,20,8]);
  }
cylinder(d=5.4,h=25);
  translate([-12,10,24-4]) rotate([0,90,0]) scale([1,0.5,1]) cylinder(d=3,h=25);
  translate([-12,-10,24-4]) rotate([0,90,0]) scale([1,0.5,1])  cylinder(d=3,h=25);
  translate([10,-12,24-4]) rotate([-90,0,0]) scale([0.5,1.0,1]) cylinder(d=3,h=25);
  translate([-10,-12,24-4]) rotate([-90,0,0]) scale([0.5,1.0,1])  cylinder(d=3,h=25);

  translate([-15,0,24-4-4-5]) rotate([0,90,0]) cylinder(d=3,h=30);

  hull()
  {
    translate([-8,0,24-4-4-5+0.75]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);

  translate([-8,0,0]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);
  }

  hull()
  {
    translate([8-3,0,24-4-4-5+0.75]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);

  translate([8-3,0,0]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);
  }

}

difference()
{
  union()
  {
     translate([0,0,24])  cylinder(d=35,h=6);
     translate([0,0,24-8])  cylinder(d=35,h=8);

    translate([0,0,2])
    {
    for ( i = [0 : 5] ){
      rotate([0,0,45])
      {
      rotate([0,0,360/5*i]) hull()
      {
      translate([40/2,0,24]) rotate([0,0,0]) cylinder(d=4,h=4);
      translate([-40/2,0,24]) rotate([0,0,0]) cylinder(d=4,h=4);
      }
      rotate([0,0,360/5*i]) hull()
      {
      translate([42/2,-2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      translate([42/2,2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      }
      rotate([0,0,360/5*(i+0.5)]) hull()
      {
      translate([42/2,-2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      translate([42/2,2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      }
    }
    }
  }
  }
    translate([-20.6/2,-20.6/2,24-8-0.5]) cube([20.6,20.6,8.5]);

    translate([0,0,24]) cylinder(d=4.5,h=8);

      rotate([0,0,45])
  {
    translate([16/2,0,24]) rotate([0,0,0]) cylinder(d=3.4,h=8);
    translate([16/2,0,24]) rotate([0,0,0]) cylinder(r1=6.2/2,r2=3.3/2,h=1.6);
  }

      rotate([0,0,45])
  {
    translate([-16/2,0,24]) rotate([0,0,0]) cylinder(d=3.4,h=8);
    translate([-16/2,0,24]) rotate([0,0,0]) cylinder(r1=6.2/2,r2=3.3/2,h=1.6);
  }

     #translate([0,20,24-4]) rotate([90,0,0]) cylinder(d=3.2,h=40);
     #translate([20,0,24-4]) rotate([0,-90,0]) cylinder(d=3.2,h=40);

for ( i = [0 : 3] ){
  rotate([0,0,360/4*i])
  {
    hull()
  {
    #translate([20-5,0,24-4+0.5]) rotate([0,-90,0]) cylinder(d=6.5,h=3.2,$fn=6);
    #translate([20-5,0,24-4-5]) rotate([0,-90,0]) cylinder(d=6.5,h=3.2,$fn=6);
  }
}
}

}

// tensioner puleys
difference()
{
  union()
  {
cylinder(r1=11/2,r2=7/2,h=3);
translate([0,0,3]) cylinder(r1=7/2,r2=11/2,h=3);
  }
  cylinder(d=3.3,h=10);
}

// tensioner puleys
difference()
{
  union()
  {
cylinder(r1=20/2,r2=17/2,h=3);
translate([0,0,3]) cylinder(r1=17/2,r2=20/2,h=3);
  }
  cylinder(d=3.3,h=10);
}

difference()
{
  union()
  {
cylinder(r1=17/2,r2=14/2,h=3);
translate([0,0,3]) cylinder(r1=14/2,r2=17/2,h=3);
  }
  cylinder(d=3.4,h=10);
}
