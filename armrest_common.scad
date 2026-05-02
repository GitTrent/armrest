/*
Under-desk removable armrest - shared OpenSCAD modules
Units: millimeters

Coordinate convention:
  X = left/right across desk
  Y = front/back; positive Y goes back under desk
  Z = vertical; positive Z goes upward

The under-desk mounting plate is intended to screw upward into the underside
of the desk.  The armrest cartridge slides into a printed dovetail rail and
is locked with M5 bolts.
*/

$fn = 48;

// ---------- user-tunable dimensions ----------
plate_w = 230;          // left/right width of permanent under-desk plate
plate_d = 110;          // depth under desk
plate_t = 12;
plate_corner_r = 8;

// Dovetail rail, centered in mount plate. Clearance is intentionally loose
// for first prototype. Tighten after test printing.
dovetail_len = 92;
dovetail_bottom_w = 48; // narrower opening at bottom of female plate
dovetail_top_w = 66;    // wider inside width
dovetail_h = 6;
dovetail_clearance = 0.30;

carriage_w = 150;
carriage_d = 95;
carriage_t = 16;
carriage_corner_r = 8;

bracket_len = 140;
bracket_height = 95;
bracket_t = 14;
bracket_wall = 13;
bracket_bolt_d = 5.4;   // clearance for M5
bracket_boss_od = 18;

beam_len = 230;
beam_w = 34;
beam_h = 30;
beam_wall = 4;

pad_len = 245;
pad_w = 100;
pad_t = 15;
pad_corner_r = 28;
pad_edge_round = 4;

wood_screw_d = 4.2;
wood_screw_head_d = 9.5;
wood_screw_head_depth = 3;

m5_clearance = 5.4;
m5_insert_d = 7.2;      // visual/clearance pocket for heat-set insert or captured nut
m5_insert_depth = 6;

// ---------- helpers ----------
module rounded_rect_2d(w, d, r) {
    hull() {
        for (x = [-w/2 + r, w/2 - r])
            for (y = [-d/2 + r, d/2 - r])
                translate([x, y]) circle(r = r);
    }
}

module rounded_box(w, d, h, r=5, center=false) {
    translate(center ? [0,0,-h/2] : [0,0,0])
        linear_extrude(height = h)
            rounded_rect_2d(w, d, min(r, w/2-0.1, d/2-0.1));
}

module screw_hole_z(d=4.2, head_d=9.5, head_depth=3, h=30) {
    // Through hole plus shallow countersink/counterbore from the bottom.
    cylinder(d=d, h=h+2, center=true);
    translate([0,0,-h/2 + head_depth/2 - 0.01])
        cylinder(d=head_d, h=head_depth+0.02, center=true);
}

module bolt_hole_x(d=5.4, len=80) {
    rotate([0,90,0]) cylinder(d=d, h=len, center=true);
}

module bolt_hole_y(d=5.4, len=80) {
    rotate([90,0,0]) cylinder(d=d, h=len, center=true);
}

module dovetail_profile_2d(bottom_w, top_w, h) {
    // 2D profile in X/Z. Bottom is open/narrow, top is wider.
    polygon(points=[
        [-bottom_w/2, 0], [ bottom_w/2, 0],
        [ top_w/2, h],    [-top_w/2, h]
    ]);
}

module dovetail_prism(len, bottom_w, top_w, h) {
    // Extrude profile along Y.
    rotate([90,0,0])
        linear_extrude(height=len, center=true)
            dovetail_profile_2d(bottom_w, top_w, h);
}

module male_dovetail(len=dovetail_len, clearance=dovetail_clearance) {
    // Slightly undersized relative to female slot.
    dovetail_prism(
        len=len,
        bottom_w=dovetail_bottom_w - 2*clearance,
        top_w=dovetail_top_w - 2*clearance,
        h=dovetail_h - clearance
    );
}

module female_dovetail_cut(len=dovetail_len, clearance=dovetail_clearance) {
    // Slightly oversized cutout. Extends just beyond bottom surface.
    translate([0,0,-0.05])
        dovetail_prism(
            len=len+1,
            bottom_w=dovetail_bottom_w + 2*clearance,
            top_w=dovetail_top_w + 2*clearance,
            h=dovetail_h + clearance + 0.1
        );
}

module triangular_side_bracket(side=1) {
    // side=1 and side=-1 are identical mirrored parts for visual placement.
    // Print flat on one side.
    mirror([side < 0 ? 1 : 0, 0, 0])
    difference() {
        union() {
            // Main triangular web, extruded in X.
            translate([-bracket_t/2,0,0])
                rotate([0,90,0])
                    linear_extrude(height=bracket_t)
                        polygon(points=[[0,0], [bracket_len,0], [0,bracket_height]]);
            // Bosses at main bolt nodes.
            for (p = [[0,0], [bracket_len,0], [0,bracket_height]])
                translate([0,p[0],p[1]])
                    rotate([0,90,0]) cylinder(d=bracket_boss_od, h=bracket_t+4, center=true);
        }

        // Weight-reducing triangular openings; leaves a thick perimeter/web.
        translate([0, bracket_wall+18, bracket_wall+12])
            rotate([0,90,0])
                linear_extrude(height=bracket_t+5, center=true)
                    polygon(points=[[0,0], [45,0], [0,36]]);
        translate([0, 68, 28])
            rotate([0,90,0])
                linear_extrude(height=bracket_t+5, center=true)
                    polygon(points=[[0,0], [48,0], [0,34]]);

        // Bolt holes through thickness at nodes.
        for (p = [[0,0], [bracket_len,0], [0,bracket_height]])
            translate([0,p[0],p[1]]) bolt_hole_x(bracket_bolt_d, bracket_t+8);
    }
}

module hollow_beam() {
    difference() {
        rounded_box(beam_len, beam_w, beam_h, r=4);
        translate([0,0,beam_wall])
            rounded_box(beam_len-2*beam_wall, beam_w-2*beam_wall, beam_h, r=2);
        // End bolt holes along X-axis are omitted; side brackets clamp around ends.
        // Pad mounting holes vertical.
        for (x=[-80, 0, 80])
            translate([x,0,beam_h/2]) cylinder(d=m5_clearance, h=beam_h+4, center=true);
    }
}

module top_pad() {
    difference() {
        // Rounded rectangle pad. Minkowski-like rounded top via stacked shells.
        union() {
            rounded_box(pad_len, pad_w, pad_t-pad_edge_round, r=pad_corner_r);
            translate([0,0,pad_t-pad_edge_round])
                rounded_box(pad_len-2, pad_w-2, pad_edge_round, r=pad_corner_r-1);
        }
        // underside mounting holes/pockets for M5 or heat-set inserts
        for (x=[-80,0,80]) {
            translate([x,0,-1]) cylinder(d=m5_clearance, h=pad_t+3);
            translate([x,0,0]) cylinder(d=m5_insert_d, h=m5_insert_depth);
        }
    }
}
