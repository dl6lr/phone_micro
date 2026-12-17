//
// Telefonsprechkapsel (Kohle) auf modern umbauen
//

$fn = 100;

// abmessungen
inner1 = 40; // inner diameter
inner2 = 20; // upper diameter
height = 10; // height of capsule

hole = 4.5;  // diameter of inner pole screw

lower();
// translate([0,0,-5]) board();
//translate([50,0,0]) upper2();

module board() {
  cylinder( d=48, h=1.6 );
}

module lower() {
difference() {
  cylinder( d1= inner1, d2=inner2, h=height );
  translate([0,0,-2]) difference() {
    cylinder( d1= inner1, d2=inner2, h=height );
    translate([0,0,5.2]) cylinder(d=inner1, h=height);
    
  }
  translate([0,0,-1]) cylinder( d=hole, h=height+2 );
}
}

module upper() {
  difference() {
    union() {
      cylinder(d=40, h=1.5);
      translate([0,0,1.5]) cylinder(d=48,h=4);
    }
    translate([0,0,-1]) cylinder(d=36,h=7);
  }
  difference() {
    union() {
      translate([-19,-3,4]) cube([38,6,1.5]);
      translate([-3,-19,4]) cube([6,38,1.5]);
    }
    cylinder(d=hole, h=7);
  }
}

module upper2() {
  difference() {
    union() {
  difference() {
    union() {
      cylinder(d=40, h=1.5);
      translate([0,0,1.5]) cylinder(d=48,h=4.5);
    }
    translate([0,0,-1]) cylinder(d=36,h=8);
    translate([0,0,2]) cylinder(d=44,h=8);
  }
      cylinder(d=9.5, h=6);
      cylinder(d=40, h=.5);
    }
    for (r = [7, 10, 13, 16]) {
      for (angle = [0 : 18 : 360]) {
        translate([sin(angle)* r, cos(angle) * r,-.5])
        cylinder(d=1+(r/10), h=1);
      }
    }
    translate([0,0,3.01]) cylinder(d=8.5,h=3,$fn=6);
    translate([0,0,1.5])cylinder(d=hole, h=7);
  }
}
