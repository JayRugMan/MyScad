/********************************************/
/*   Hatchet and butt spike, 1 in dowel     */
/*               2026-12-23                 */
/********************************************/

// Prop head and queue for a leftover dowel about a foot long.
// The edge and the spike tip are blunt. Beard notch from a Viking
// axe, pipe bowl from a tomahawk, short fluke and langets from a
// French medieval head, faceted butt spike, and Hardman in English
// runes on the cheek. It is a handled display piece.
//
// Bambu PLA Basic on the P1S. Preset
// "Bambu PLA Basic @BBL P1S 0.4 nozzle", process 0.16 mm Optimal.
// 0.40 mm lines in this file, 0.16 mm layers. Do not scale.
// That process draws a 0.42 mm line, so every joint wall is at least
// 1.6 mm. Print it as it sits. The head is sole on the bed, edge to
// +X, eye vertical. The spike is mouth on the bed, point up. The
// blade is the outer edge and the hook, screw cheek on the bed. The
// thin edge sits up off that cheek and wants support. The dovetail
// tail sits about 1 mm up as well, so the same PLA support interface
// goes under it for a few layers. The socket floor climbs at 60° and
// the socket is open at the top, so the head joint needs no support.
// part "both" puts the blade beside the spike, on the +X side of the
// head. part "head", "spike", or "beard" is that piece.
//
// The dowel is about 12 in, 304.8 mm. The bore is 26.0 mm, the slide
// size from the PETG coupler on this dowel (calipers 25.38 to 25.5).
// It has not been printed in PLA. On the spike the dowel stops where
// the bore turns into a 60° cone. That cone is the roof, so the mouth
// can face the bed and still print empty. The head bore goes through.
// Two #8 x 1 in coarse drywall screws lock the head, and two lock
// the spike. They enter
// the +Y face through teardrop holes. Predrill the dowel 1/8 in,
// 21 mm deep, the same pilot as the coupler. The bugle head sits
// on the face.
//
// The eye wall and the spike wall are 4.8 mm. The edge and the spike
// tip are 1.6 mm. The fluke, the bowl rim, and the spike past the
// cone are solid in the mesh.
//
// The edge is one curve from the shoulder down into a hook. The seam
// is a vertical face at the notch, where that edge meets the thicker
// body. The blade piece is the whole outer curve, hook included. A
// dovetail on the blade drops into a socket in the head. The socket
// is wider inside than at the mouth, so the blade cannot pull off
// the seam. The tail is 0.2 mm small on each side and one layer
// clear of the floor. Glue fills that gap. Preview shows the foot of
// dowel with the parts on it. Render and the STL are the print parts
// only, beside that sample.

/* [View] */
part = "both"; // [both, head, spike, beard]

/* [Stock] */
dowel_d = 25.4;
dowel_len = 304.8;      // about a foot
bore_d = 26.0;          // PETG slide on this dowel. Unproven in PLA.
line = 0.4;
layer = 0.16;       // 0.16 mm Optimal
lead_h = 2.4;
lead_r = lead_h / tan(60);

/* [Eye] */
eye_wall = 4.8;         // 12 lines around the bore
cheek = bore_d + 2 * eye_wall;
collar_z = 52;          // top of the eye. Bore exits here.
collar_back = -(bore_d / 2 + eye_wall);
collar_front = bore_d / 2 + eye_wall + 2.4;

/* [Poll] */
poll_top = 28;          // flat deck the bowl sits on
shoulder_run = 8;
platform_len = 20;
platform_end = collar_back - shoulder_run;
poll_x = platform_end - platform_len;
poll_t = 22;            // across the poll
bowl_d = 10;
bowl_rim_d = 14;
bowl_depth = 8;         // 50 layers of 0.16. Floor stays thick.
rim_h = 2.4;
bowl_x = (poll_x + platform_end) / 2;

/* [Bit] */
// The notch opens on the bed. Both walls are 60° from the bed.
// The edge is one curve. Control points run from the shoulder,
// out to the right, and down into the hook.
notch_x = 52;
notch_run = 14;
notch_z = notch_run * tan(60);
notch_l = notch_x - notch_run;
notch_r = notch_x + notch_run;
edge_t = 1.6;           // 4 lines. Blunt prop edge, head and beard.
horn = [34, 58];
crest = [48, 64];
shoulder = [64, 56];
edge_c = [
    shoulder,
    [90, 46],
    [94, 6],
    [78, -16],
    [60, -44]
];
// Belly of the hook. Starts on the sole at the notch and meets a
// 2 mm flat at the tip, so the point is wide enough to print.
belly_c = [
    [notch_r, 0],
    [62, -16],
    [57, -32],
    [58, -44]
];
curve_n = 32;

/* [Dovetail] */
// Vertical seam at the notch peak. The socket is in the head and the
// tail is on the blade. The blade slides down from the top. The mouth
// is the narrow end, on the seam. The tail is wider, back in the
// thicker body. Walls stay at least four lines. The floor of the
// socket rises at 60° from the bed, from the rune side toward the
// screw cheek, so the head prints that joint with no support.
seam_hy = 3.2;          // half the thickness at the notch. Full 6.4 mm.
joint_in_x = 36;        // envelope station inboard of the seam
joint_in_hy = 6;
dt_skin = 1.6;          // 4 lines. Thinnest wall beside the joint.
dt_mouth = 2.4;         // 6 lines across the mouth
dt_tail = 4.8;          // 12 lines across the wide end
dt_depth = 6;           // how far the tail reaches into the head
dt_fit = 0.2;           // slide room on each side. Glue fills it.
dt_weld = 0.4;          // tail overlaps the blade so the mesh is one solid

/* [Fluke] */
fluke_x1 = -(bore_d / 2 + 1.6);
fluke_h = 14;
fluke_base_t = 8;       // 20 lines
fluke_tip_t = 1.6;

/* [Langets] */
langet_h = 20;
langet_t = 3.2;         // 8 lines, sticks out from each cheek
langet_w = 8;

/* [Spike] */
spike_wall = 4.8;       // 12 lines on the flats
socket_h = 40;          // straight bore. Cone starts here.
spike_h = 40;
tip = 1.6;              // 4 lines. Blunt prop point.

/* [Screws] */
// #8 coarse. Same clearance hole as the coupler. The roof is 60°
// from the bed, same construction as that sleeve's crown.
screw_clear_d = 5.6;
head_screw_z = [28, 42];
spike_screw_z = [14, 28];

/* [Preview] */
sample_gap = 20;

/* [Derived] */
bore_r = bore_d / 2;
fluke_cx = (collar_back + fluke_x1) / 2;
fluke_w = fluke_x1 - collar_back;
flat_r = bore_r + spike_wall;
collar_d = flat_r / cos(22.5) * 2;
cone_h = bore_r * tan(60);
// Vertex of the octagon slopes in faster than the flat.
vertex_inset = (flat_r - tip / 2) / cos(22.5);
// Quartic and cubic Bezier. t is 0 at the first point and 1 at the last.
function bez5(p0, p1, p2, p3, p4, t) =
    let (u = 1 - t)
    p0 * pow(u, 4) + p1 * 4 * pow(u, 3) * t + p2 * 6 * pow(u, 2) * t * t
        + p3 * 4 * u * pow(t, 3) + p4 * pow(t, 4);
function bez4(p0, p1, p2, p3, t) =
    let (u = 1 - t)
    p0 * pow(u, 3) + p1 * 3 * pow(u, 2) * t + p2 * 3 * u * t * t
        + p3 * pow(t, 3);
function line_at_z0(p, q) =
    let (t = p[1] / (p[1] - q[1]))
    [p[0] + (q[0] - p[0]) * t, 0];
function lerp_z(a, b, x) =
    a[1] + (b[1] - a[1]) * (x - a[0]) / (b[0] - a[0]);
function layer_up(z) = ceil((z - 1e-9) / layer) * layer;
function layer_down(z) = floor((z + 1e-9) / layer) * layer;

edge_raw = [
    for (i = [0:curve_n])
        bez5(edge_c[0], edge_c[1], edge_c[2], edge_c[3], edge_c[4], i / curve_n)
];
belly_raw = [
    for (i = [0:curve_n])
        bez4(belly_c[0], belly_c[1], belly_c[2], belly_c[3], i / curve_n)
];
head_edge = [for (p = edge_raw) if (p[1] > 0) p];
beard_edge = [for (p = edge_raw) if (p[1] < 0) p];
glue_out = line_at_z0(head_edge[len(head_edge) - 1], beard_edge[0]);
// Outer curve from the sole down to the tip, then the belly back up.
hook_down = concat([glue_out], beard_edge);
hook_back = [for (i = [curve_n - 1:-1:0]) belly_raw[i]];
head_profile = concat(
    [
        [poll_x, 0],
        [poll_x, poll_top],
        [platform_end, poll_top],
        [collar_back, collar_z],
        [collar_front, collar_z],
        horn,
        crest
    ],
    head_edge,
    hook_down,
    hook_back,
    [[notch_x, notch_z], [notch_l, 0]]
);
edge_max_x = max([for (p = edge_raw) p[0]]);
beard_min_x = min([for (p = concat(hook_down, hook_back)) p[0]]);
beard_drop = -min([for (p = concat(hook_down, hook_back)) p[1]]);
// The seam is the notch peak. The socket stays under the crest line.
seam_x = notch_x;
dt_mouth_h = dt_mouth / 2;
dt_tail_h = dt_tail / 2;
dt_back_x = seam_x - dt_depth;
ceil_inner = lerp_z(horn, crest, dt_back_x);
ceil_seam = lerp_z(crest, shoulder, seam_x);
seam_top = ceil_seam;
// The tail follows the crest, which is higher than the seam.
blade_z_max = max(seam_top, crest[1]);
// Low corner of the socket floor, one skin above the notch peak.
dt_z0 = layer_up(notch_z + dt_skin);
dt_rise = dt_tail * tan(60);
// Envelope half-width at the back of the tail. The hull is linear.
dt_t = (dt_back_x - joint_in_x) / (seam_x - joint_in_x);
hy_back = joint_in_hy + (seam_hy - joint_in_hy) * dt_t;
// The envelope hull is still opening at the seam, so the real cheek
// is a little outside the station. The blade lays on that cheek.
slab_r = 0.4;
lay_lift = joint_in_hy + (seam_hy - joint_in_hy)
    * (seam_x - joint_in_x - slab_r) / (seam_x - joint_in_x)
    - seam_hy;
cheek_y = seam_hy + lay_lift;
// Laid blade: assembly +Z lands toward -Y. The tail's min X is dt_back_x.
blade_root_x = dt_back_x;
head_body = seam_x - poll_x;
head_span = edge_max_x - poll_x;
spike_span = flat_r * 2;
// Spike and blade share the +X side. The blade sits +Y of the spike.
spike_x = seam_x + sample_gap + flat_r;
cheek_out = cheek / 2 + langet_t - 0.4;
beard_print_y = flat_r + sample_gap + blade_z_max;
blade_far_x = sample_gap + edge_max_x + dt_depth;
sample_x = part == "spike" ? spike_span : head_span;
print_w = part == "both" ? max(spike_x + flat_r, blade_far_x) - poll_x
    : part == "spike" ? spike_span
    : part == "beard" ? edge_max_x - blade_root_x
    : head_body;
print_d = part == "spike" ? spike_span
    : part == "head" ? cheek_out * 2
    : part == "beard" ? seam_top + beard_drop
    : beard_print_y + beard_drop + cheek_out;
spike_H = socket_h + spike_h + 0.4;

assert(part == "both" || part == "head" || part == "spike" || part == "beard",
    "part");
assert(edge_t >= 4 * line, "edge is under four lines");
assert(eye_wall == 4.8, "eye wall drifted from 4.8 mm");
assert(notch_z / notch_run >= tan(60) - 1e-6, "beard notch wants support");
assert((collar_z - poll_top) / shoulder_run >= tan(60) - 1e-6,
    "poll shoulder wants support");
assert(fluke_x1 < -bore_r, "fluke meets the bore");
assert(fluke_w >= 3.2, "fluke base is under 3.2 mm");
assert(bore_d > dowel_d, "bore is smaller than the dowel");
assert(platform_len / 2 >= bowl_rim_d / 2 + 2, "bowl rim hangs off the deck");
assert(poll_t / 2 >= bowl_rim_d / 2 + 2, "bowl rim hangs off the poll cheek");
assert(head_screw_z[0] - screw_clear_d / 2 > langet_h, "lower screw hits a langet");
assert(head_screw_z[1] + screw_clear_d < collar_z, "upper screw breaks the collar top");
assert(tip >= 4 * line, "tip is under four lines");
assert(spike_h / vertex_inset >= tan(60) - 1e-6, "spike wants support");
assert(socket_h + cone_h + 4 < socket_h + spike_h, "cone reaches the tip");
assert(spike_wall - lead_r >= 3.2, "mouth chamfer breaks the collar");
assert(spike_screw_z[0] - screw_clear_d / 2 > lead_h, "lower screw meets the mouth");
assert(spike_screw_z[1] + screw_clear_d < socket_h, "upper screw meets the cone");
assert(print_w < 256, "the set is wider than the bed");
assert(print_d < 256, "the set is deeper than the bed");
assert(dowel_len > socket_h + collar_z, "dowel is shorter than the two sockets");
assert(glue_out[0] - notch_r >= 12, "sole face is short");
assert(edge_c[4][0] - belly_c[3][0] >= 4 * line, "hook tip is under four lines");
assert(edge_c[4][1] == belly_c[3][1], "hook tips are not level");
assert(beard_min_x > bore_r + 8, "beard meets the dowel");
assert(horn[0] < dt_back_x && dt_back_x < crest[0],
    "socket back left the horn");
assert(crest[0] < seam_x && seam_x < shoulder[0], "seam left the crest");
assert(dt_skin >= 4 * line, "dovetail wall is under four lines");
assert(abs(dt_skin / line - round(dt_skin / line)) < 1e-6,
    "dovetail wall is off the line grid");
assert(abs(dt_mouth / line - round(dt_mouth / line)) < 1e-6,
    "dovetail mouth is off the line grid");
assert(abs(dt_tail / line - round(dt_tail / line)) < 1e-6,
    "dovetail tail is off the line grid");
assert(abs(dt_depth / line - round(dt_depth / line)) < 1e-6,
    "dovetail depth is off the line grid");
assert(abs(dt_z0 / layer - round(dt_z0 / layer)) < 1e-6,
    "socket floor is off the layer grid");
assert(seam_hy - dt_mouth_h >= dt_skin, "mouth breaks the cheek");
assert(hy_back - dt_tail_h >= dt_skin, "tail breaks the cheek");
assert(dt_tail_h - dt_mouth_h >= 1.2, "dovetail undercut is shallow");
assert(dt_tail_h - dt_mouth_h >= 4 * dt_fit, "clearance eats the lock");
assert(dt_depth - dt_fit >= 4, "tail is short");
assert(min(ceil_inner, ceil_seam) - (dt_z0 + dt_rise) >= 8,
    "socket floor meets the crest");
assert(cheek_y - (dt_tail_h - dt_fit) >= 4 * layer,
    "tail sits on the bed");
assert(beard_print_y - blade_z_max >= flat_r + 4,
    "blade meets the spike on the bed");

module side_profile() {
    // X to the right, Y up. Rotated later so Y becomes Z.
    // The hook is part of this outline. The seam cuts it off later.
    polygon(head_profile);
}

module silhouette() {
    // Profile thickness is the eye width. The envelope cuts it back.
    rotate([90, 0, 0])
        linear_extrude(cheek, center = true)
            side_profile();
}

module slab(x, hy) {
    // Tall enough to cover the hook below the sole and the crest.
    translate([x, 0, 10])
        cube([0.8, hy * 2, 200], center = true);
}

module envelope() {
    // Stations taper the cheeks. Each pair is a straight facet.
    stations = [
        [poll_x, poll_t / 2],
        [platform_end, poll_t / 2],
        [collar_back, cheek / 2],
        [collar_front, cheek / 2],
        [joint_in_x, joint_in_hy],
        [notch_x, seam_hy],
        [notch_r, edge_t / 2],
        [edge_max_x + 0.4, edge_t / 2]
    ];
    for (i = [0:len(stations) - 2])
        hull() {
            slab(stations[i][0], stations[i][1]);
            slab(stations[i + 1][0], stations[i + 1][1]);
        }
}

module fluke() {
    // Short spike on the poll side of the collar, clear of the bore.
    hull() {
        translate([fluke_cx, 0, collar_z])
            cube([fluke_w, fluke_base_t, 0.8], center = true);
        translate([fluke_cx, 0, collar_z + fluke_h])
            cube([1.6, fluke_tip_t, 0.8], center = true);
    }
}

module bowl_rim() {
    translate([bowl_x, 0, poll_top - 0.2])
        cylinder(d = bowl_rim_d, h = rim_h + 0.2, $fn = 48);
}

module langets() {
    // Short straps on the cheeks, below the screws, standing on the bed.
    for (side = [-1, 1])
        translate([0, side * (cheek / 2 + langet_t / 2 - 0.4), langet_h / 2])
            cube([langet_w, langet_t, langet_h], center = true);
}

module head_bore() {
    translate([0, 0, -1])
        cylinder(d = bore_d, h = collar_z + 2, $fn = 96);
    // Lead-in at the sole. Wider on the bed, 60° from the bed.
    cylinder(h = lead_h, d1 = bore_d + 2 * lead_r, d2 = bore_d, $fn = 96);
}

module bowl_cut() {
    translate([bowl_x, 0, poll_top - bowl_depth])
        cylinder(d = bowl_d, h = bowl_depth + rim_h + 2, $fn = 48);
}

module diamond(x, z, span) {
    s = span / sqrt(2);
    translate([x, 0, z])
        rotate([0, 45, 0])
            cube([s, cheek, s], center = true);
}

module screw_profile(r) {
    // Circle with the crown replaced by a 60° roof. +Y in this
    // profile becomes +Z on the part.
    roof = 60;
    touch_x = r * sin(roof);
    touch_y = r * cos(roof);
    peak_y = touch_y + touch_x * tan(roof);
    difference() {
        circle(r = r, $fn = 48);
        translate([-r - 1, touch_y])
            square([r * 2 + 2, r + 1]);
    }
    polygon([
        [-touch_x, touch_y],
        [0, peak_y],
        [touch_x, touch_y]
    ]);
}

module screw_hole(z, face_y) {
    // From 1 mm inside the bore out past the +Y face.
    r = screw_clear_d / 2;
    span = face_y + 4 - (bore_r - 1);
    translate([0, face_y + 4, z])
        rotate([90, 0, 0])
            linear_extrude(span)
                screw_profile(r);
}

module face_groove(x1, z1, x2, z2) {
    // 1.2 mm wide, 0.8 mm into the -Y cheek.
    y = -(cheek / 2) + 0.3;
    hull() {
        translate([x1, y, z1])
            cube([1.2, 1.0, 1.2], center = true);
        translate([x2, y, z2])
            cube([1.2, 1.0, 1.2], center = true);
    }
}

module rune_glyph(ox, oz, w, h, strokes) {
    // strokes are [x1, z1, x2, z2] in 0..1 of the glyph box. Z grows up.
    for (s = strokes)
        face_groove(
            ox + s[0] * w, oz + s[1] * h,
            ox + s[2] * w, oz + s[3] * h
        );
}

module rune() {
    // HARDMAN in the Anglo-Saxon futhorc, on the flat cheek opposite
    // the screws. Heardman is the older spelling of the same name,
    // Old English heordman, a herdsman, from northern England.
    // H hægl (two stems, two bars), A ac, R rad, D dæg, M mann, N nyd.
    // HARD sits over MAN. The strokes are the 1.2 mm cheek groove.
    h = 12;
    top = 37.2;
    bot = 23;
    haegl = [
        [0.09, 0, 0.09, 1],
        [0.91, 0, 0.91, 1],
        [0.09, 0.82, 0.91, 0.55],
        [0.09, 0.58, 0.91, 0.28]
    ];
    ac = [
        [0.12, 0, 0.12, 1],
        [0.12, 0.92, 0.96, 0.98],
        [0.96, 0.98, 0.12, 0.46]
    ];
    rad = [
        [0.14, 0, 0.14, 1],
        [0.14, 0.94, 0.84, 0.76],
        [0.84, 0.76, 0.48, 0.48],
        [0.48, 0.48, 0.98, 0.02]
    ];
    daeg = [
        [0.08, 0, 0.08, 1],
        [0.92, 0, 0.92, 1],
        [0.08, 0.98, 0.92, 0.02],
        [0.92, 0.98, 0.08, 0.02]
    ];
    mann = [
        [0.08, 0, 0.08, 1],
        [0.92, 0, 0.92, 1],
        [0.08, 0.98, 0.92, 0.46],
        [0.92, 0.98, 0.08, 0.46]
    ];
    nyd = [
        [0.50, 0, 0.50, 1],
        [0.02, 0.74, 0.98, 0.28]
    ];
    rune_glyph(-15.5, top, 7.6, h, haegl);
    rune_glyph(-6.1, top, 6.6, h, ac);
    rune_glyph(2.3, top, 6.2, h, rad);
    rune_glyph(10.3, top, 7.6, h, daeg);
    rune_glyph(-10.7, bot, 7.6, h, mann);
    rune_glyph(-1.3, bot, 6.6, h, ac);
    rune_glyph(7.1, bot, 6.0, h, nyd);
}

module poll_groove(y1, z1, y2, z2) {
    // 1.2 mm wide, 0.8 mm into the poll face.
    x = poll_x + 0.3;
    hull() {
        translate([x, y1, z1])
            cube([1.0, 1.2, 1.2], center = true);
        translate([x, y2, z2])
            cube([1.0, 1.2, 1.2], center = true);
    }
}

module poll_mark() {
    poll_groove(-5, 22, 0, 12);
    poll_groove(5, 22, 0, 12);
}

module body_core() {
    intersection() {
        silhouette();
        envelope();
    }
}

module outboard() {
    // Everything past the vertical seam goes with the blade.
    translate([seam_x, -40, -120])
        cube([200, 80, 360]);
}

module dt_prism(x_back, x_mouth, half_back, half_mouth, z0, z1) {
    // Trapezoid in plan. Wide at x_back, narrow at x_mouth.
    translate([0, 0, z0])
        linear_extrude(z1 - z0)
            polygon([
                [x_back, -half_back],
                [x_mouth, -half_mouth],
                [x_mouth, half_mouth],
                [x_back, half_back]
            ]);
}

module above_ramp(z0, y0, y1) {
    // Solid above a plane that climbs at 60° from the bed as Y grows.
    // The low edge is y0. Used as the socket floor and the tail seat.
    rise = (y1 - y0) * tan(60);
    rotate([0, 0, 90])
        rotate([90, 0, 0])
            translate([0, 0, -400])
                linear_extrude(800)
                    polygon([
                        [y0, z0],
                        [y1, z0 + rise],
                        [y1, z0 + rise + 500],
                        [y0, z0 + 500]
                    ]);
}

module socket() {
    // Open through the top of the head and through the seam. The floor
    // is the ramp, so there is no flat ceiling and no bridge.
    intersection() {
        dt_prism(
            dt_back_x,
            seam_x + dt_weld,
            dt_tail_h,
            dt_mouth_h,
            dt_z0 - 2,
            collar_z + 40
        );
        above_ramp(dt_z0, -dt_tail_h, dt_tail_h);
    }
}

module tail() {
    // Same trapezoid, 0.2 mm small, one layer off the floor. The wide
    // end stops short of the back wall. The neck overlaps the blade.
    hb = dt_tail_h - dt_fit;
    hm = dt_mouth_h - dt_fit;
    intersection() {
        dt_prism(
            dt_back_x + dt_fit,
            seam_x + dt_weld,
            hb,
            hm,
            dt_z0,
            collar_z + 40
        );
        above_ramp(dt_z0 + layer, -dt_tail_h, dt_tail_h);
        silhouette();
    }
}

module blade_plate() {
    // Assembly pose. The seam face meets the head. The tail sticks
    // through that face into the socket.
    difference() {
        union() {
            intersection() {
                body_core();
                outboard();
            }
            tail();
        }
        diamond(60, 34, 8);
    }
}

module blade_laid() {
    // Screw cheek on the bed. The root is thickest, so that face is
    // down and the thin edge is up. The tail is raised off that face.
    // The edge and the tail want PLA support interface.
    translate([0, 0, cheek_y])
        rotate([90, 0, 0])
            mirror([0, 1, 0])
                blade_plate();
}

module head() {
    difference() {
        union() {
            difference() {
                body_core();
                outboard();
            }
            fluke();
            bowl_rim();
            langets();
        }
        head_bore();
        bowl_cut();
        socket();
        diamond(30, 36, 8);
        rune();
        poll_mark();
        for (z = head_screw_z)
            screw_hole(z, cheek / 2);
    }
}

module octagon(flat, h) {
    // flat is the center-to-flat radius. A flat faces +Y.
    rotate([0, 0, 22.5])
        cylinder(d = flat / cos(22.5) * 2, h = h, $fn = 8);
}

module spike_taper() {
    // Octagon shrinking to the tip. The base slab sinks into the collar.
    hull() {
        translate([0, 0, socket_h - 0.4])
            octagon(flat_r, 0.8);
        translate([0, 0, socket_h + spike_h - 0.4])
            octagon(tip / 2, 0.8);
    }
}

module spike_bore() {
    translate([0, 0, -1])
        cylinder(d = bore_d, h = socket_h + 1, $fn = 96);
    // Roof of the socket. 60° from the bed, closes over the dowel.
    translate([0, 0, socket_h])
        cylinder(d1 = bore_d, d2 = 0, h = cone_h, $fn = 96);
    // Lead-in. Wider on the bed.
    cylinder(h = lead_h, d1 = bore_d + 2 * lead_r, d2 = bore_d, $fn = 96);
}

module butt_mark() {
    // Chevron on the flat opposite the screws. 1.2 mm wide, 0.8 mm deep.
    // The point is toward the tip here. The queue is turned point-down
    // on the dowel, and the point then faces the ground, same as the poll.
    y = -flat_r + 0.3;
    hull() {
        translate([-4, y, 16])
            cube([1.2, 1.0, 1.2], center = true);
        translate([0, y, 26])
            cube([1.2, 1.0, 1.2], center = true);
    }
    hull() {
        translate([4, y, 16])
            cube([1.2, 1.0, 1.2], center = true);
        translate([0, y, 26])
            cube([1.2, 1.0, 1.2], center = true);
    }
}

module queue() {
    difference() {
        union() {
            octagon(flat_r, socket_h);
            spike_taper();
        }
        spike_bore();
        butt_mark();
        for (z = spike_screw_z)
            screw_hole(z, flat_r);
    }
}

module printable() {
    color([0.45, 0.48, 0.52]) {
        if (part == "head" || part == "both")
            head();
        if (part == "spike" || part == "both")
            translate([part == "both" ? spike_x : 0, 0, 0])
                queue();
        if (part == "beard" || part == "both") {
            // Both: +X with the spike, then +Y so the hook clears it.
            // Beard alone: the tail root sits on the origin.
            xB = part == "both"
                ? seam_x + sample_gap - blade_root_x
                : -blade_root_x;
            yB = part == "both" ? beard_print_y : seam_top;
            translate([xB, yB, 0])
                blade_laid();
        }
    }
}

module assembly() {
    // Foot of dowel. Spike caps the bottom, head sits at the top.
    // The spike is turned point-down. This is preview only.
    dowel_z0 = spike_H - socket_h;
    color([0.45, 0.28, 0.14])
        translate([0, 0, dowel_z0])
            cylinder(d = dowel_d, h = dowel_len, $fn = 64);
    color([0.45, 0.48, 0.52]) {
        if (part == "head" || part == "both" || part == "beard")
            translate([0, 0, dowel_z0 + dowel_len - collar_z]) {
                head();
                if (part == "both" || part == "beard")
                    blade_plate();
            }
        if (part == "spike" || part == "both")
            translate([0, 0, spike_H])
                rotate([180, 0, 0])
                    queue();
    }
}

if ($preview)
    assembly();

translate([sample_x + sample_gap, 0, 0])
    printable();
