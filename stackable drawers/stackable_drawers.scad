// Parametric stackable drawer system
// Units: millimetres. Set TYPE to 0, 1, or 2.
TYPE=0; // 0=250 cube, 1=250x250x125, 2=125x250x125
W=[250,250,125][TYPE]; D=250; H=[250,125,125][TYPE]; wall=3; clearance=1.2;
module box_shell(){ cube([W,D,wall]); translate([0,0,H-wall]) cube([W,D,wall]); cube([wall,D,H]); translate([W-wall,0,0]) cube([wall,D,H]); translate([0,D-wall,0]) cube([W,wall,H]); }
module top_pegs(){ for(x=[15,W-23]) for(y=[15,D-23]) translate([x,y,H]) cube([8,8,4]); }
module slide_rails(){ translate([15,15,H]) cube([6,D-30,4]); translate([W-21,15,H]) cube([6,D-30,4]); }
module bottom_channels(){ translate([13,15,-4]) cube([3,D-30,4]); translate([22,15,-4]) cube([3,D-30,4]); translate([W-23,15,-4]) cube([3,D-30,4]); translate([W-14,15,-4]) cube([3,D-30,4]); }
module side_interface(){ for(z=[30,80]) { translate([W,15,z]) cube([4,D-30,6]); translate([-4,15,z-2]) cube([3,D-30,3]); translate([-4,15,z+5]) cube([3,D-30,3]); translate([-4,15,z]) cube([3,3,5]); translate([-4,D-18,z]) cube([3,3,5]); } }
module cabinet_runners(){ translate([wall,20,16]) cube([6,D-35,6]); translate([W-wall-6,20,16]) cube([6,D-35,6]); }
module drawer(){ dw=W-2*(wall+clearance); dd=D-wall-clearance; dh=H-wall-2*clearance; translate([wall+clearance,clearance,clearance]){ cube([dw,dd,wall]); cube([dw,wall,dh]); translate([0,dd-wall,0]) cube([dw,wall,dh]); cube([wall,dd,dh]); translate([dw-wall,0,0]) cube([wall,dd,dh]); } cube([W,8,dh+2]); translate([(W-min(80,W-40))/2,-10,dh/2-6]) cube([min(80,W-40),10,12]); translate([wall+clearance-1,20,16]) cube([5,D-35,5]); translate([wall+clearance+dw-4,20,16]) cube([5,D-35,5]); }
module assembly(){ box_shell(); top_pegs(); slide_rails(); bottom_channels(); side_interface(); cabinet_runners(); }
assembly();
