//
// Telefonsprechkapsel (Kohle) auf modern umbauen
// 20200615 Anmerkungen von Rainer
//

$fn = 100;

// abmessungen
lower1 = 40; // lower outer diameter
h1 = 3.1;    // lower height
upper1 = 48; // upper outer diameter
htot = 6;    // total height
inner2 = 20; // upper diameter
pole = 10;   // pole dia
idiff=4;     // diff of inner dia
hole = 4.5;  // diameter of inner pole screw
thick=0.7;   // thickness of mesh

upper3();
//corpus();

module upper3() {
  difference() {
    corpus();
    for (r = [9, 12, 15]) {
      for (angle = [0 : 18 : 360]) {
        translate([sin(angle)* r, cos(angle) * r,-.5])
        cylinder(d=1+(r/10), h=htot);
      }
    }
    translate([0,0,3.01]) cylinder(d=9,h=3,$fn=6);
    translate([0,0,1.5])cylinder(d=hole, h=7);
  }
}

module corpus() {
  difference() {
    union() {
      difference() {
        union() {
          cylinder(d1=lower1-idiff, d2=lower1, h=h1);
          translate([0,0,h1]) cylinder(d=upper1,h=htot-h1);
        }
        translate([0,0,-1]) cylinder(d1=lower1-2*idiff, d2=lower1-idiff,h=htot);
        translate([0,0,3.6]) cylinder(d=upper1-idiff,h=htot);
    }
      cylinder(d=pole, h=6);
      cylinder(d=lower1-idiff, h=thick);
    }
            translate([-6.7, 6, 0]) resize(newsize=[14,12,.3]) mirror([0,1,0]) linear_extrude(height = .3, center = true) import("BL_Logo_3.svg");
  }
}