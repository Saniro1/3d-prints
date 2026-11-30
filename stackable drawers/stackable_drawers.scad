// Parametric stackable drawer system
// Units: millimetres. Set TYPE to 0, 1, or 2.
TYPE=0; // 0=250 cube, 1=250x250x125, 2=125x250x125
W=[250,250,125][TYPE]; D=250; H=[250,125,125][TYPE]; wall=3; clearance=1.2;
module box_shell(){
  cube([W,D,wall]); cube([W,D,wall],false); translate([0,0,H-wall]) cube([W,D,wall]);
  cube([wall,D,H]); translate([W-wall,0,0]) cube([wall,D,H]); translate([0,D-wall,0]) cube([W,wall,H]);
}
module top_pegs(){ for(x=[15,W-23]) for(y=[15,D-23]) translate([x,y,H]) cube([8,8,4]); }
module bottom_collars(){
  for(x=[13,W-25]) for(y=[13,D-25]) {
    translate([x,y,-4]) cube([12,3,4]); translate([x,y+9,-4]) cube([12,3,4]);
    translate([x,y+3,-4]) cube([3,6,4]); translate([x+9,y+3,-4]) cube([3,6,4]);
  }
}
module side_interface(){
  for(y=[15,D-23]) translate([W,y,40]) cube([4,8,8]);
  for(y=[13,D-25]) {
    translate([-4,y,38]) cube([4,12,3]); translate([-4,y+9,38]) cube([4,12,3]);
    translate([-4,y+3,38]) cube([4,3,6]); translate([-4,y+12,38]) cube([4,3,6]);
  }
}
module drawer(){
  dw=W-2*(wall+clearance); dd=D-wall-clearance; dh=H-wall-2*clearance;
  translate([wall+clearance,clearance,clearance]) {
    cube([dw,dd,wall]); cube([dw,wall,dh]); translate([0,dd-wall,0]) cube([dw,wall,dh]);
    cube([wall,dd,dh]); translate([dw-wall,0,0]) cube([wall,dd,dh]);
  }
  cube([W,8,dh+2]); translate([(W-min(80,W-40))/2,-10,dh/2-6]) cube([min(80,W-40),10,12]);
}
module assembly(){ box_shell(); top_pegs(); bottom_collars(); side_interface(); }
assembly();
