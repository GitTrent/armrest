include <armrest_common.scad>

/* Permanent under-desk mounting plate.
   Print with bottom/dovetail side facing up if you want the rail surfaces clean,
   or flat desk side down for maximum plate flatness. */

module under_desk_mount_plate() {
    difference() {
        union() {
            rounded_box(plate_w, plate_d, plate_t, r=plate_corner_r);
            // extra rail cheeks on the underside around the dovetail channel
            translate([0,0,-4]) rounded_box(dovetail_top_w+24, dovetail_len+12, 4, r=4);
        }

        // Female dovetail opens downward from the underside.
        translate([0,0,-4.05]) female_dovetail_cut();

        // Wood screw holes upward into desk; heads recessed on bottom side.
        for (x=[-plate_w/2+25, plate_w/2-25])
            for (y=[-plate_d/2+22, plate_d/2-22])
                translate([x,y,plate_t/2]) screw_hole_z(wood_screw_d, wood_screw_head_d, wood_screw_head_depth, plate_t+12);

        // Optional middle screw holes.
        for (x=[-45,45])
            translate([x,0,plate_t/2]) screw_hole_z(wood_screw_d, wood_screw_head_d, wood_screw_head_depth, plate_t+12);

        // Lock-bolt holes/pockets from underside into the sliding carriage.
        for (x=[-35,35]) {
            translate([x,-plate_d/2+22,-7]) cylinder(d=m5_clearance, h=20);
            translate([x,-plate_d/2+22,-7]) cylinder(d=10, h=4);
        }
    }
}

under_desk_mount_plate();
