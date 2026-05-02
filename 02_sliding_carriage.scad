include <armrest_common.scad>

/* Removable carriage. Male dovetail slides into the under-desk plate.
   Print with flat bottom on build plate; dovetail will be on top. */

module sliding_carriage() {
    difference() {
        union() {
            rounded_box(carriage_w, carriage_d, carriage_t, r=carriage_corner_r);
            translate([0,0,carriage_t]) male_dovetail();

            // bracket lug bosses along left/right sides
            for (x=[-carriage_w/2+18, carriage_w/2-18])
                for (y=[-carriage_d/2+18, carriage_d/2-18])
                    translate([x,y,carriage_t/2]) cylinder(d=18, h=carriage_t+1, center=true);
        }

        // Holes for attaching triangular brackets to carriage.
        for (x=[-carriage_w/2+18, carriage_w/2-18])
            for (y=[-carriage_d/2+18, carriage_d/2-18])
                translate([x,y,carriage_t/2]) cylinder(d=m5_clearance, h=carriage_t+8, center=true);

        // Lock-bolt insert pockets aligned to mount plate.
        for (x=[-35,35]) {
            translate([x,-carriage_d/2+18,0]) cylinder(d=m5_insert_d, h=m5_insert_depth);
            translate([x,-carriage_d/2+18,0]) cylinder(d=m5_clearance, h=carriage_t+6);
        }
    }
}

sliding_carriage();
