// =====================================================================================
//  OSA touch-panel case:  official Raspberry Pi 7" Touch Display (v1, 800x480)
//                         + Raspberry Pi 4B + Lightside Instruments GPIB4PI rev 2.1 (stacked)
//  Parametric OpenSCAD (tested with OpenSCAD 2021.01).            v0.6  2026-11-27 (open GPIB end, 2 pyramids, feet with M4 inserts)
//
//  Parts (set `part` below, or on the command line:  openscad -D 'part="lid"' -o lid.stl ...)
//    "assembly"  - everything in place (preview only)
//    "bezel"     - front frame that holds the glass edge          (print face down)
//    "plate"     - back plate + Pi/GPIB "pod" walls                (print as modelled)
//    "lid"       - pod lid with 4 strap pyramids + 4 M4 bosses     (print as exported)
//    "spacers"   - 4 spacers between display frame and plate
//    "template"  - 1.2 mm fit-check template: lay it on the back of the display BEFORE
//                  printing the rest (holes must match the M3 holes, opening must clear
//                  the display adapter board, arrow shows the Pi USB/Ethernet direction)
//
//  Coordinate system: seen from the BACK of the display, landscape.
//    X = along the long side (0..192.96 = glass), Y = along the short side (0..110.76),
//    Z = depth, 0 at the glass front, increasing toward the back of the case.
//
//  Sources: Raspberry Pi 7" display mechanical drawing (2015), GPIB4PI rev 2.1 KiCad files
//  (github.com/lightside-instruments/gpib4pi), Raspberry Pi 4B mechanical drawing.
//  Values marked  [MEASURE]  are estimates: check them on your hardware.
// =====================================================================================

part = "assembly";   // [assembly, bezel, plate, lid, spacers, template]

/* ---------------- display (official 7" v1) ---------------- */
LW = 192.96;            // glass width  (X)
LH = 110.76;            // glass height (Y)
glass_t   = 2.5;        // glass thickness at the overhang                     [MEASURE]
module_t  = 5.96;       // glass front -> back of metal frame
frame_x0  = 11.89;      // glass edge -> metal frame edge, X (drawing "11.89"; matches a case built on real hardware)
frame_y1  = 6.63;       // glass top edge -> frame edge, Y (drawing "6.63")
frame_w   = 164.9;
frame_h   = 100.6;
frame_y0  = LH - frame_y1 - frame_h;            // = 3.53
// 4 x M3 threaded holes in the metal frame (126.2 x 65.65)
// (v0.3 fix: the 21.58 dimension is measured from the GLASS edge, not from the metal frame)
disp_m3 = [ for (dx=[20, 20+126.2]) for (dy=[21.58, 21.58+65.65])
            [frame_x0 + dx, LH - dy] ];
// 4 x M2.5 Pi standoffs (58 x 49)
pi_hole0 = [frame_x0 + 48.45, frame_y0 + frame_h - 20.8 - 49];   // lower-left Pi hole

/* ---------------- Raspberry Pi 4B + GPIB4PI ---------------- */
pi_z0      = 20;        // glass front -> underside of the Pi PCB (display spec "20 mm incl. standoffs")
pcb_t      = 1.4;
pi_top     = pi_z0 + pcb_t;
stack_gap  = 25;        // Pi PCB top -> GPIB4PI PCB bottom = length of the M2.5 standoffs (measured: 25)
gpib_pcb_t = 1.6;
gpib_conn_h = 15;       // height of the GPIB connector above the GPIB4PI board              [MEASURE]
gpib_z0    = pi_top + stack_gap;                       // underside of the GPIB4PI board
gpib_top_z = gpib_z0 + gpib_pcb_t + gpib_conn_h;       // glass front -> top of the GPIB connector
// Pi board origin (board corner with the hole at (3.5,3.5)); USB/Ethernet face +X
pi_o = pi_hole0 - [3.5, 3.5];

/* ---------------- case ---------------- */
wall      = 2.4;        // bezel wall (long sides)
end_wall  = 7.5;        // bezel wall at the left/right ends: holds the plate screws OUTSIDE the glass
clr       = 0.4;        // gap around the glass
lip_t     = 2.0;        // bezel lip in front of the glass
lip_w     = 5.0;        // how far the lip covers the glass (black border is >= 11 mm)
r_out     = 5;          // outer corner radius
plate_gap = 6.0;        // sets the bezel depth (drawing frame back -> plate). Unchanged since v0.3
spacer_h  = 4.0;        // printed spacers (v0.5: 3 mm, v0.6.1: 4 mm after test fit)
plate_t   = 2.5;
plate_z0  = module_t + plate_gap;        // front face of the plate (= bezel rim)
plate_z1  = plate_z0 + plate_t;          // back face of the plate (pod walls start here)
pod_wall  = 2.5;
lid_t     = 4.0;
top_clear = 7.0;        // gap above the GPIB connector in the model (v0.5: +5 mm, the connector hit the lid in v0.3)
lid_z0    = gpib_top_z + top_clear;      // underside of the lid
lid_z1    = lid_z0 + lid_t;              // back face of the case (mounting plane)

// pod clearances around the Pi board
dsi_clear    = 6.0;     // SD/DSI end: room for the display ribbon loop
usb_clear    = 3.5;     // USB/Eth end (ports stick out ~2.2 mm)
bottom_clear = 3.0;     // USB-C / micro-HDMI side
header_clear = 4.0;     // GPIO side: room for the display power jumper wires
pod_in  = [pi_o[0] - dsi_clear, pi_o[1] - bottom_clear,
           pi_o[0] + 85 + usb_clear, pi_o[1] + 56 + header_clear];      // [x0,y0,x1,y1]
// stand feet: two feet on one long edge of the plate. Free standing, the case rests on the feet
// and on the edge of the lid and leans back by stand_tilt.
stand_feet = true;      // false: no feet (wall / strap mounting only)
feet_edge  = 1;         // +1: feet on the GPIO-header edge -> USB-C/HDMI point UP when standing
                        // -1: feet on the USB-C/HDMI edge
stand_tilt = 15;        // lean-back angle [deg]
foot_w     = 16;
foot_t     = 12;        // v0.6: thick enough for an M4 heat-set insert
foot_x     = [30, LW - 30];
foot_root  = 16;        // how far the foot block reaches in from the plate edge
foot_ins_d = 5.6;       // M4 heat-set insert hole (check your insert's spec)
foot_ins_l = 10;        // hole depth, perpendicular to the table

// v0.6: the pod walls and the lid stop at the Pi's stacking screws (board x = 61.5) on the
// USB/GPIB side. The whole USB/Ethernet/GPIB end is open, so a right-angle GPIB cable has room.
post_r   = 4.0;
post_off = 3.0;                                       // posts sit this far outside the side walls
post_x1  = pi_hole0[0] + 58 + 2;                      // +X posts, just past the stacking screws
pod_out = [pod_in[0]-pod_wall, pod_in[1]-pod_wall, post_x1 + post_r, pod_in[3]+pod_wall];   // +X end open

/* ---------------- fasteners ---------------- */
m3_clear   = 3.4;
m3_pilot   = 2.6;       // self-tapping M3 into plastic; use 4.0 for M3 heat-set inserts
// strap pyramids (v0.6: two, side by side in the middle of the lid). Each has two crossing tunnels
// through the base: one horizontal strap runs through both, or a vertical strap through each.
strap_w    = 20;
tun_w      = strap_w + 2;   // tunnel width
tun_h      = 4.5;           // tunnel height (two 2 mm straps can cross)
pyr_base   = 40;            // square base
pyr_top    = 28;            // square flat top
pyr_h      = tun_h + 3.5;   // height above the lid
pyr_gap    = 4;

// lid-screw posts at the pod corners
posts = [ for (x=[pod_out[0]-post_off, post_x1])
          for (y=[pod_out[1]-post_off, pod_out[3]+post_off]) [x, y] ];
// lid may reach toward the SD end, but stays clear of the display screw heads
lid_x0  = max([for (p = disp_m3) if (p[0] < LW/2) p[0]]) + 2.75 + 1.5;
pyr_mid = [(lid_x0 + pod_out[2]) / 2, (pod_out[1] + pod_out[3]) / 2];
pyr_c   = [ for (s = [-1, 1]) pyr_mid + [s * (pyr_base + pyr_gap)/2, 0] ];

// bezel <-> plate screws: in the glass overhang outside the metal frame
// (v0.3: in the thick end walls, outside the glass, so the display drops in from the back)
bez_scr = [ for (x=[-clr - end_wall/2, LW + clr + end_wall/2]) for (y=[20, LH-20]) [x, y] ];

$fn = 40;
eps = 0.01;

// outer outline of bezel/plate
o0 = [-(clr+end_wall), -(clr+wall)];
o1 = [LW+clr+end_wall, LH+clr+wall];

// ====================================================================================
module rrect(p0, p1, r) {         // 2D rounded rectangle from corner p0 to corner p1
    translate([p0[0]+r, p0[1]+r]) offset(r=r) square([p1[0]-p0[0]-2*r, p1[1]-p0[1]-2*r]);
}
module box(p0, p1, z0, z1) { translate([p0[0], p0[1], z0]) cube([p1[0]-p0[0], p1[1]-p0[1], z1-z0]); }

// ------------------------------------------------------------------ bezel
module bezel() {
    difference() {
        union() {
            // walls + lip
            difference() {
                translate([0,0,-lip_t]) linear_extrude(plate_z0 + lip_t) rrect(o0, o1, r_out);
                // glass pocket
                translate([0,0,0]) linear_extrude(plate_z0 + 1) rrect([-clr,-clr], [LW+clr, LH+clr], 1.5);
                // window
                translate([0,0,-lip_t-1]) linear_extrude(lip_t + 2)
                    rrect([lip_w, lip_w], [LW-lip_w, LH-lip_w], 2);
            }
        }
        for (p = bez_scr) translate([p[0], p[1], plate_z0 - 8]) cylinder(d=m3_pilot, h=9);
    }
}

// ------------------------------------------------------------------ back plate + pod
module pod_walls() {
    difference() {
        union() {
            box([pod_out[0],pod_out[1]], [pod_out[2],pod_out[3]], plate_z1 - eps, lid_z0);
            for (p = posts) hull() {
                translate([p[0], p[1], plate_z1 - eps]) cylinder(r=post_r, h=lid_z0 - plate_z1 + eps);
                // web to the wall
                translate([min(max(p[0], pod_out[0]), pod_out[2]) - 0.5, min(max(p[1], pod_out[1]), pod_out[3]) - 0.5, plate_z1])
                    cube([1, 1, lid_z0 - plate_z1]);
            }
        }
        // hollow
        box([pod_in[0],pod_in[1]], [pod_in[2],pod_in[3]], plate_z1 - 1, lid_z0 + 1);
        // lid screw holes
        for (p = posts) translate([p[0], p[1], lid_z0 - 12]) cylinder(d=m3_pilot, h=13);
        port_cutouts();
    }
}

module port_cutouts() {
    // (+X end: no wall since v0.6; USB-A, Ethernet, GPIB and the display power cable are open)
    // -Y side: USB-C power, 2x micro-HDMI, audio
    box([pi_o[0]+3, pod_out[1]-1], [pi_o[0]+61, pod_in[1]+1], pi_top - 1.5, pi_top + 10);
    // -X end: micro-SD card slot (under the board)
    box([pod_out[0]-1, pi_o[1]+18], [pod_in[0]+1, pi_o[1]+38], pi_z0 - 4, pi_z0 + 0.5);
    // +Y side: ventilation slots
    for (x = [pi_o[0]+8 : 6 : pod_out[2] - post_r - 6])
        hull() for (z = [pi_top + 4, lid_z0 - 5])
            translate([x, pod_in[3]-1, z]) rotate([-90,0,0]) cylinder(d=3, h=pod_wall+2, $fn=16);
}

back_low = [feet_edge > 0 ? posts[1][1] + post_r : posts[0][1] - post_r, lid_z1];   // back contact: lid edge (Y, Z)
function floorY(z) = back_low[0] + feet_edge * (back_low[1] - z) * tan(stand_tilt);
edgeY = feet_edge > 0 ? o1[1] : o0[1];
// direction from the table up into the foot (perpendicular to the table), in (Y, Z)
foot_n = [-feet_edge * cos(stand_tilt), -sin(stand_tilt)];
foot_zs = plate_z0 + foot_t/2 + 1.5;                  // insert hole starts here on the tip face
module feet() {
    for (x = foot_x) hull() {
        box([x - foot_w/2, edgeY - feet_edge*foot_root], [x + foot_w/2, edgeY - feet_edge*foot_root + 0.01], plate_z0, plate_z0 + foot_t);
        z0 = plate_z0;  z1 = plate_z0 + foot_t;          // tip cut parallel to the table
        box([x - foot_w/2 + 2, floorY(z0)], [x + foot_w/2 - 2, floorY(z0) + 0.01], z0, z0 + 0.01);
        box([x - foot_w/2 + 2, floorY(z1)], [x + foot_w/2 - 2, floorY(z1) + 0.01], z1 - 0.01, z1);
    }
}
module feet_inserts() {           // M4 heat-set insert holes, perpendicular to the table
    a = atan2(feet_edge * cos(stand_tilt), -sin(stand_tilt));    // rotates +Z onto foot_n
    for (x = foot_x)
        translate([x, floorY(foot_zs) - foot_n[0], foot_zs - foot_n[1]]) rotate([a, 0, 0])
            cylinder(d=foot_ins_d, h=foot_ins_l + 1);
}

module plate() {
    difference() {
        union() {
            translate([0,0,plate_z0]) linear_extrude(plate_t) rrect(o0, o1, r_out);
            pod_walls();
            if (stand_feet) feet();
        }
        if (stand_feet) feet_inserts();
        // pod opening (display adapter board, ribbons)
        box([pod_in[0], pod_in[1]], [pod_in[2], pod_in[3]], plate_z0 - 1, plate_z1 + 1);
        // display M3 holes + head counterbore
        for (p = disp_m3) translate([p[0], p[1], plate_z0 - 1]) cylinder(d=m3_clear, h=plate_t + 2);
        // bezel screws
        for (p = bez_scr) translate([p[0], p[1], plate_z0 - 1]) cylinder(d=m3_clear, h=plate_t + 2);
        // label
        translate([pod_in[2] + 4, pod_out[1] + 4, plate_z1 - 0.6])
            linear_extrude(1) text("GPIB / USB", size=4, halign="left");
    }
}

// ------------------------------------------------------------------ lid + strap pyramids
module pyramid_solid(c) {          // frustum standing on the back face of the lid
    hull() {
        translate([c[0], c[1], lid_z1 - eps]) linear_extrude(eps) square(pyr_base, center=true);
        translate([c[0], c[1], lid_z1 + pyr_h - eps]) linear_extrude(eps) square(pyr_top, center=true);
    }
}
module pyramid_tunnels(c) {        // two crossing strap tunnels, floor = lid back face
    for (r = [0, 90]) translate([c[0], c[1], lid_z1 - eps]) rotate(r)
        translate([-(pyr_base/2 + 1), -tun_w/2, 0]) cube([pyr_base + 2, tun_w, tun_h + eps]);
}
module lid_outline() {
    hull() {
        translate([pod_out[0], pod_out[1]]) square([pod_out[2]-pod_out[0], pod_out[3]-pod_out[1]]);
        for (p = posts)  translate(p) circle(r=post_r);
        for (c = pyr_c)  translate(c) square(pyr_base, center=true);
    }
}
module lid() {
    difference() {
        union() {
            translate([0,0,lid_z0]) linear_extrude(lid_t) lid_outline();
            for (c = pyr_c)  pyramid_solid(c);
        }
        for (c = pyr_c) pyramid_tunnels(c);
        // lid -> pod posts: countersunk M3 so straps lie flat over the heads
        for (p = posts) {
            translate([p[0], p[1], lid_z0 - 1]) cylinder(d=m3_clear, h=lid_t + 2);
            translate([p[0], p[1], lid_z1 - 1.8]) cylinder(d1=m3_clear, d2=6.6, h=1.8 + eps);
        }
        // vents: two rows on each side of the pyramids, over the inside of the pod
        for (y = [pod_in[1] + 4, pod_in[1] + 8.5, pod_in[3] - 8.5, pod_in[3] - 4])
            translate([0,0,lid_z0-1]) linear_extrude(lid_t+2)
                hull() for (x=[pod_in[0] + 8, pod_out[2] - post_r - 8]) translate([x, y]) circle(d=3, $fn=16);
    }
}

// ------------------------------------------------------------------ spacers (frame -> plate)
module spacer() { difference() { cylinder(d=7, h=spacer_h); translate([0,0,-1]) cylinder(d=m3_clear, h=spacer_h+2); } }
module spacers() { for (i=[0:3]) translate([i*10, 0, 0]) spacer(); }

// ------------------------------------------------------------------ fit template
module template() {
    difference() {
        linear_extrude(1.2) rrect(o0, o1, r_out);
        translate([0,0,-1]) linear_extrude(4) {
            translate([pod_in[0], pod_in[1]]) square([pod_in[2]-pod_in[0], pod_in[3]-pod_in[1]]);
            for (p = disp_m3) translate(p) circle(d=4.0);
            for (p = bez_scr) translate(p) circle(d=m3_clear);
        }
        // arrow + text: Pi USB/Ethernet + GPIB connector face this way (+X)
        translate([0,0,0.6]) linear_extrude(1) {
            translate([pod_in[2] + 4, LH/2]) polygon([[0,-5],[10,-5],[10,-9],[18,0],[10,9],[10,5],[0,5]]);
            translate([LW/2, 6]) text("BACK VIEW - USB/ETH/GPIB ->", size=4.5, halign="center");
            translate([pod_in[0] - 3, LH/2]) rotate(90) text("SD / DSI end", size=4, halign="center");
        }
    }
}

// ------------------------------------------------------------------ preview helpers
module ghost_hw() {
    // display: glass + metal frame
    color("black", 0.5) box([0,0], [LW, LH], 0, glass_t);
    color("silver", 0.5) box([frame_x0, frame_y0], [frame_x0+frame_w, frame_y0+frame_h], glass_t, module_t);
    // Pi
    color("green", 0.6) box(pi_o, pi_o + [85,56], pi_z0, pi_top);
    color("silver", 0.6) box(pi_o + [85-21+2.2, 2.0], pi_o + [85+2.2, 54], pi_top, pi_top + 16);   // USB/Eth block
    // GPIB4PI (board bottom ~19 mm above the Pi on the extra stacking header)
    gz = gpib_z0;
    color("darkgreen", 0.6) box(pi_o, pi_o + [85,56], gz, gz + 1.6);
    color("steelblue", 0.7) box(pi_o + [72, 0.65], pi_o + [85+8, 55.35], gz + 1.6, gpib_top_z);
}

module assembly() {
    ghost_hw();
    color("dimgray") bezel();
    color("lightgray") plate();
    color("orange") lid();
    color("white") for (p = disp_m3) translate([p[0], p[1], plate_z0 - spacer_h]) spacer();
}

// ------------------------------------------------------------------ output
if (part == "assembly") assembly();
else if (part == "bezel")    translate([0,0,lip_t]) bezel();                          // face down
else if (part == "plate")    translate([0,0,-plate_z0]) plate();                       // plate on bed, walls up
else if (part == "lid")      translate([0,0,-lid_z0]) lid();                           // inside face on bed, pyramids up
else if (part == "spacers")  spacers();
else if (part == "template") template();

// handy numbers in the console
echo(str("Outer size: ", o1[0]-o0[0], " x ", o1[1]-o0[1], " mm, depth ", lid_z1 + pyr_h + lip_t, " mm (front lip to pyramid tops)"));
echo(str("Display M3 holes (from glass lower-left corner, back view): ", disp_m3));
echo(str("Free standing: leans back ", stand_tilt, " deg; feet stick out ", abs(floorY(plate_z0) - edgeY), " mm"));
echo(str("Pod outside: X ", pod_out[0], "..", pod_out[2], "  Y ", pod_out[1], "..", pod_out[3]));
echo(str("Strap pyramids: ", pyr_c, "   lid X ", lid_x0, "..", pod_out[2]));
