/********************************************/
/*     Coupler for two 1 in dowels          */
/*               2026-12-21                 */
/********************************************/

// Splices two 1 in dowels into the rod for a filament rack. The dowels
// are 3 ft, the rod is 5 ft, and the sleeve sits between the frames.
// Bambu PETG Basic on the P1S. Preset "Bambu PETG Basic @BBL P1S - 80".
// 0.40 mm lines, 0.20 mm layers. No supports.
// Process profile "0.20mm Strength @BBL X1C", the 0.20 mm Strength
// profile that includes the P1S 0.4 nozzle. It sets 6 walls and 25%
// grid infill. Solid infill is not required. The 8 mm wall is the
// plastic in the model. Six walls are about 2.7 mm of solid around a hole.
//
// Print it as it sits: sole on the bed, opening up, length along X.
// Do not rotate it in the slicer. A brim helps a sole this long.
// The layers run along the pole, which is the way a bend loads the joint.
// The arm tops are a 60° crest and the sole covers the lower wall out
// to 60° from the bed, so a 45° support threshold stays off.
//
// On the rack the screw face is up and the opening is down. Roll the
// sleeve over after printing. The rounded walls are the sides.
//
// Four #8 x 1 in coarse drywall screws, the 1 in ones already on hand.
// The sink is a cone at 60° from the bed, wide on the sole face, so the
// slicer's 45° support threshold stays off. A #8 bugle head is 0.315 to
// 0.363 in across. The mouth is 10 mm, so the large head sits just under
// the face and a small head seats deeper. The sole is 6.0 mm so that
// deeper head still stops about 4 mm short of the far side. Predrill
// 21 mm deep through each hole: 1/8 in for hardwood, 7/64 in for
// softwood (Bolt Depot straight bit).
// Slide the sleeve onto one dowel from the end, push the dowel ends
// together until they touch, then drive the screws. There is no stop
// between the ends. The sole face sits about 6 mm outside the dowel.
//
// Preview shows the dowels and the screws. Render and the STL are
// the sleeve alone, beside where the sample sat.

/* [Dowel] */
dowel_d = 25.4;       // calipers read 25.38 to 25.5; 25.4 is the size to use
bore_d = 26.0;        // clears the 25.5 high spot so the sleeve slides on
grip = 72;            // mm of sleeve on each dowel. Keep a multiple of 0.4
length = grip * 2;

/* [Wall] */
wall = 8.0;           // 20 lines. The bending section
screw_plastic = 6.0;  // sole stack under the bore, 15 lines. Keeps the screw point in the dowel
arm_from_top = 60;    // inner wall meets the bed at this angle
sole_w = 36.8;        // covers the outer wall out to 60° from the bed

/* [Screws] */
// #8 coarse. Hole clears a 0.187 in major (the large end of published #8
// drywall specs). Mouth clears a 0.363 in bugle head.
screw_len = 25.4;
screw_clear_d = 5.6;
mouth_d = 10.0;           // 25 lines. Cone opens on the sole face
sink_from_bed = 60;       // same overhang rule as the arms
screw_outer = 16;             // from each end. 11 mm of plastic remains past the 10 mm mouth
screw_inner = grip - 20;     // 20 mm from the butt. 36 mm from the outer screw

/* [Mouth] */
chamfer_len = 2.4;    // mouth lead-in

/* [Preview] */
sample_gap = 20;
stub = 40;            // dowel stick-out in the preview sample
sample_x = length + stub;

bore_r = bore_d / 2;
outer_r = bore_r + wall;
bore_cz = bore_r + screw_plastic;
screw_xs = [
    screw_outer,
    screw_inner,
    length - screw_inner,
    length - screw_outer
];

assert(screw_plastic < screw_len, "sole is thicker than the screw");
assert(sink_from_bed >= 60, "countersink would want support");
cone_h = (mouth_d - screw_clear_d) / 2 * tan(sink_from_bed);
assert(cone_h < screw_plastic, "countersink breaks through the sole");
// Smallest published head sits deepest. Its point stays 4 mm inside the dowel.
small_head_z = (mouth_d - 0.315 * 25.4) / 2 * tan(sink_from_bed);
assert(screw_plastic - small_head_z > 4, "screw tip breaks out of the dowel");
large_head_z = (mouth_d - 0.363 * 25.4) / 2 * tan(sink_from_bed);
assert(large_head_z > 0.2, "large bugle head stands proud of the sole");
assert(screw_outer + 12 < screw_inner, "the two screws on a dowel are stacked");
assert(screw_inner + 12 < grip, "inner screw is too close to the butt");

module arm_gap() {
    // Top opening. The cut is a radial wedge so the bore wall ends at
    // arm_from_top instead of closing over the dowel.
    reach = outer_r + wall;
    a = arm_from_top;
    polygon([
        [0, 0],
        [-reach * sin(a), reach * cos(a)],
        [-reach * sin(a), reach],
        [ reach * sin(a), reach],
        [ reach * sin(a), reach * cos(a)]
    ]);
}

module arm_knob() {
    // Round end, with the crown replaced by a 60° roof. A full circle
    // extruded along X would be a horizontal rod and would ask for support.
    knob_r = wall / 2;
    roof = 60;
    touch_x = knob_r * sin(roof);
    touch_y = knob_r * cos(roof);
    peak_y = touch_y + touch_x * tan(roof);
    union() {
        difference() {
            circle(r = knob_r, $fn = 64);
            translate([-knob_r - 1, touch_y])
                square([knob_r * 2 + 2, knob_r + 1]);
        }
        polygon([
            [-touch_x, touch_y],
            [0, peak_y],
            [touch_x, touch_y]
        ]);
    }
}

module section_2d() {
    // Bore center at the origin, +Y up. The sole bottom is at y = -bore_cz,
    // which lands on z = 0 after section_extruded() places the bore.
    knob_at = bore_r + wall / 2 + 0.4;
    kx = knob_at * sin(arm_from_top);
    ky = knob_at * cos(arm_from_top);
    sole_top = -outer_r * cos(60) + 0.8;

    union() {
        difference() {
            union() {
                // Clip the round wall at the sole face. The sole is thinner
                // than the side wall, and that face is the outside.
                intersection() {
                    circle(r = outer_r, $fn = 160);
                    translate([-outer_r - 1, -bore_cz])
                        square([outer_r * 2 + 2, outer_r + bore_cz + 1]);
                }
                translate([-sole_w / 2, -bore_cz])
                    square([sole_w, sole_top + bore_cz]);
            }
            circle(r = bore_r, $fn = 160);
            arm_gap();
        }
        for (side = [-1, 1])
            translate([side * kx, ky])
                arm_knob();
    }
}

module section_extruded() {
    // 2D +Y (up) -> world +Z, 2D +X (side) -> world +Y, extrusion -> world +X.
    translate([0, 0, bore_cz])
        rotate([0, 90, 0])
            rotate([0, 0, 90])
                linear_extrude(height = length, convexity = 8)
                    section_2d();
}

module screw_holes() {
    // Wide end on the bed. The cone narrows at 60° from the bed, then
    // the clearance hole runs straight into the bore. No flat shelf.
    for (x = screw_xs) {
        translate([x, 0, -0.01])
            cylinder(h = cone_h + 0.02, r1 = mouth_d / 2, r2 = screw_clear_d / 2, $fn = 64);
        translate([x, 0, cone_h - 0.01])
            cylinder(h = bore_cz - cone_h, d = screw_clear_d, $fn = 48);
    }
}

module mouth_chamfers() {
    flare = bore_r + chamfer_len;
    translate([-0.01, 0, bore_cz])
        rotate([0, 90, 0])
            cylinder(h = chamfer_len + 0.01, r1 = flare, r2 = bore_r, $fn = 120);
    translate([length + 0.01, 0, bore_cz])
        rotate([0, -90, 0])
            cylinder(h = chamfer_len + 0.01, r1 = flare, r2 = bore_r, $fn = 120);
}

module coupler() {
    difference() {
        section_extruded();
        screw_holes();
        mouth_chamfers();
    }
}

module reference_parts() {
    color("BurlyWood", 0.55) {
        translate([-stub, 0, bore_cz])
            rotate([0, 90, 0])
                cylinder(h = stub + grip, d = dowel_d, $fn = 80);
        translate([grip, 0, bore_cz])
            rotate([0, 90, 0])
                cylinder(h = grip + stub, d = dowel_d, $fn = 80);
    }
    color("DimGray") {
        head_d = 0.325 * 25.4;
        head_h = 0.039 * 25.4;
        shank_d = 0.164 * 25.4;
        z_rim = (mouth_d - head_d) / 2 * tan(sink_from_bed);
        for (x = screw_xs)
            translate([x, 0, z_rim]) {
                cylinder(h = head_h, r1 = head_d / 2, r2 = shank_d / 2, $fn = 32);
                translate([0, 0, head_h])
                    cylinder(h = screw_len - head_h, d = shank_d, $fn = 24);
            }
    }
}

module printable() {
    coupler();
}

if ($preview) {
    printable();
    reference_parts();
}

translate([sample_x + sample_gap, 0, 0])
    printable();
