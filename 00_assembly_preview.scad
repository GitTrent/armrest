include <armrest_common.scad>
use <01_under_desk_mount_plate.scad>
use <02_sliding_carriage.scad>
use <03_side_bracket_left.scad>
use <04_side_bracket_right.scad>
use <05_arm_beam.scad>
use <06_top_pad.scad>

// Non-printing visual desk slab
module desk_preview() {
    color([0.72,0.50,0.32,0.35])
        translate([0, plate_d/2-20, plate_t+10])
            cube([320, 230, 28], center=true);
}

// Permanent plate shown under desk. Dovetail side faces downward.
color("dimgray") under_desk_mount_plate();

// Removable armrest cartridge, slightly pulled forward in Y for visibility.
translate([0,-4,-20]) {
    color("black") sliding_carriage();

    // left/right triangular brackets placed under carriage and reaching forward
    color("gray") {
        translate([-58,-carriage_d/2+12,-70]) rotate([0,0,0]) triangular_side_bracket(side=1);
        translate([ 58,-carriage_d/2+12,-70]) rotate([0,0,0]) triangular_side_bracket(side=-1);
    }

    // box beam and pad at front
    color("black") translate([0,-carriage_d/2-bracket_len+beam_len/2-20,-70]) hollow_beam();
    color("#222222") translate([0,-carriage_d/2-bracket_len+beam_len/2-20,-42]) top_pad();
}

desk_preview();
