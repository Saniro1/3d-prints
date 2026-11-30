// Parametric stackable drawer system
// Units: millimetres. Set TYPE to 0, 1, or 2.
TYPE=0; // 0=250 cube, 1=250x250x125, 2=125x250x125
W=[250,250,125][TYPE]; D=250; H=[250,125,125][TYPE]; wall=3; clearance=1.2;
module box_shell(){ difference(){ cube([W,D,H]); translate([wall,-0.1,wall]) cube([W-2*wall,D-wall+0.2,H-2*wall]); } }
module drawer(){ dw=W-2*(wall+clearance); dd=D-wall-clearance; dh=H-wall-2*clearance; translate([wall+clearance,clearance,clearance]){ difference(){ cube([dw,dd,dh]); translate([wall,wall,wall]) cube([dw-2*wall,dd-wall+0.1,dh-wall]); } } translate([0,0,0]) cube([W,8,dh+2]); }
module top_pegs(){ for(x=[15,W-23]) for(y=[15,D-23]) translate([x,y,H]) cube([8,8,4]); }
module assembly(){ box_shell(); top_pegs(); }
assembly();
