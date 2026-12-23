/********************************************/
/*  Battle axe and butt spike, 1 1/8 dowel  */
/*               2026-12-23                 */
/********************************************/

// Prop head and queue for a 1 1/8 in rod. Both edges are the same
// curve, mirrored, so the head is double-bitted. Each edge is bearded.
// The head is wider and taller than the 1 in hatchet. Faceted butt
// spike, langets, and Hardman in English runes. The edges and the
// spike tip are blunt. It is a handled display piece.
//
// Bambu PLA Basic on the P1S, same as the hatchet. Preset
// "Bambu PLA Basic @BBL P1S 0.4 nozzle", process 0.16 mm Optimal.
// 0.40 mm lines in this file, 0.16 mm layers. Do not scale.
// That process draws a 0.42 mm line, so every joint wall is at least
// 1.6 mm. Print it as it sits. The head is sole on the bed, edges to
// ±X, eye vertical. The spike is mouth on the bed, point up. Each
// blade is the outer edge and the hook, screw cheek on the bed. The
// thin edge sits up off that cheek and wants support. Each dovetail
// tail sits about 1 mm up as well, so the same PLA support interface
// goes under it for a few layers. Each socket floor climbs at 60° and
// the socket is open at the top, so the head joint needs no support.
// part "both" puts both blades on the −Y side, past the spike.
// part "head", "spike", or "beard" is that piece.
//
// The dowel is 1 1/8 in, 28.575 mm, the nominal size. It has not
// been calipered. The preview haft is 3 ft so the head and the queue
// sit apart. Set dowel_len when this stick is measured. The bore is
// the nominal diameter plus the 0.6 mm slide from the 1 in PETG
// coupler. It has not been printed in PLA. On the spike the dowel
// stops where the bore turns into a 60° cone. That cone is the roof,
// so the mouth can face the bed and still print empty. The head bore
// goes through. Two #8 x 1 in coarse drywall screws lock the head,
// and two lock the spike. They enter the +Y face through teardrop
// holes. Predrill the dowel 1/8 in, 21 mm deep, the same pilot as
// the coupler. The bugle head sits on the face.
//
// The eye wall and the spike wall are 4.8 mm. The edges and the spike
// tip are 1.6 mm. The spike past the cone is solid in the mesh.
//
// Each edge is one curve from the shoulder down into a hook. The seam
// is a vertical face at the notch, where that edge meets the thicker
// body. Each blade piece is the whole outer curve, hook included. A
// dovetail on the blade drops into a socket in the head. The socket
// is wider inside than at the mouth, so the blade cannot pull off
// the seam. The tail is 0.2 mm small on each side and one layer
// clear of the floor. Glue fills that gap. Both tails are the same
// way up: the floor climbs toward the screw cheek. Preview shows the
// haft with the parts on it. Render and the STL are the print parts
// only, beside that sample.

/* [View] */
part = "both"; // [both, head, spike, beard]

/* [Stock] */
dowel_d = 28.575;       // 1 1/8 in nominal. Not calipered.
dowel_len = 914.4;      // 3 ft preview. This stick was not measured.
bore_d = dowel_d + 0.6; // 1 in coupler slide. Unproven in PLA.
line = 0.4;
layer = 0.16;       // 0.16 mm Optimal
lead_h = 2.4;
lead_r = lead_h / tan(60);

/* [Eye] */
eye_wall = 4.8;         // 12 lines around the bore
cheek = bore_d + 2 * eye_wall;
collar_z = 80;          // top of the eye. Bore exits here.
collar_front = bore_d / 2 + eye_wall + 3.2;

/* [Bit] */
// Each notch opens on the bed. Both walls are 60° from the bed.
// The right edge is one curve. The left edge is that curve mirrored.
notch_x = 72;
notch_run = 16;
notch_z = notch_run * tan(60);
notch_l = notch_x - notch_run;
notch_r = notch_x + notch_run;
edge_t = 1.6;           // 4 lines. Blunt prop edge, head and beard.
horn = [40, 96];
crest = [64, 112];
shoulder = [92, 96];
edge_c = [
    shoulder,
    [118, 80],
    [124, 8],
    [110, -28],
    [96, -70]
];
// Belly of the hook. Starts on the sole at the notch and meets a
// 2 mm flat at the tip, so the point is wide enough to print.
belly_c = [
    [notch_r, 0],
    [80, -24],
    [76, -48],
    [94, -70]
];
curve_n = 32;

/* [Dovetail] */
// Vertical seam at each notch peak. The socket is in the head and the
// tail is on the blade. The blade slides down from the top. The mouth
// is the narrow end, on the seam. The tail is wider, back in the
// thicker body. Walls stay at least four lines. The floor of the
// socket rises at 60° from the bed, from the rune side toward the
// screw cheek, so the head prints that joint with no support. Y is
// not mirrored. Both sockets climb toward the screw cheek.
seam_hy = 4.8;          // half the thickness at the notch. Full 9.6 mm.
joint_in_x = 50;        // envelope station inboard of the seam
joint_in_hy = 12;
dt_skin = 1.6;          // 4 lines. Thinnest wall beside the joint.
dt_mouth = 4.8;         // 12 lines across the mouth
dt_tail = 8.0;          // 20 lines across the wide end
dt_depth = 8;           // how far the tail reaches into the head
dt_fit = 0.2;           // slide room on each side. Glue fills it.
dt_weld = 0.4;          // tail overlaps the blade so the mesh is one solid
bed_gap = 12;           // between parts on the bed. The blades are long.

/* [Langets] */
langet_h = 40;
langet_t = 3.2;         // 8 lines, sticks out from each cheek
langet_w = 12;

/* [Spike] */
spike_wall = 4.8;       // 12 lines on the flats
socket_h = 56;          // straight bore. Cone starts here.
spike_h = 48;
tip = 1.6;              // 4 lines. Blunt prop point.

/* [Screws] */
// #8 coarse. Same clearance hole as the coupler and the hatchet.
// The roof is 60° from the bed.
screw_clear_d = 5.6;
head_screw_z = [52, 68];
spike_screw_z = [20, 40];

/* [Preview] */
sample_gap = 20;

/* [Derived] */
bore_r = bore_d / 2;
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
// Right bit, then the same chain mirrored back to the eye.
right_chain = concat(
    [[collar_front, collar_z], horn, crest],
    head_edge,
    hook_down,
    hook_back,
    [[notch_x, notch_z], [notch_l, 0]]
);
left_chain = [
    for (i = [len(right_chain) - 1:-1:0])
        [-right_chain[i][0], right_chain[i][1]]
];
head_profile = concat(right_chain, left_chain);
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
// Laid and turned so the long axis of each blade runs along X.
// The tail reaches inboard of the seam, so it sets the short side.
blade_short = edge_max_x - dt_back_x;
blade_long = blade_z_max + beard_drop;
cheek_out = cheek / 2 + langet_t - 0.4;
head_span = edge_max_x * 2;
spike_span = flat_r * 2;
// Spike on the -Y side. Both blades stack further -Y, past the spike.
spike_y = -(cheek_out + bed_gap + flat_r);
spike_far = spike_y - flat_r;
blade_y1 = spike_far - bed_gap - blade_short;
blade_y2 = blade_y1 - bed_gap - blade_short;
sample_x = part == "spike" ? spike_span : head_span;
print_w = part == "spike" ? spike_span
    : part == "beard" ? blade_long
    : max(blade_long, seam_x * 2);
print_d = part == "spike" ? spike_span
    : part == "head" ? cheek_out * 2
    : part == "beard" ? blade_short * 2 + bed_gap
    : cheek_out - blade_y2;
spike_H = socket_h + spike_h + 0.4;

assert(part == "both" || part == "head" || part == "spike" || part == "beard",
    "part");
assert(edge_t >= 4 * line, "edge is under four lines");
assert(eye_wall == 4.8, "eye wall drifted from 4.8 mm");
assert(notch_z / notch_run >= tan(60) - 1e-6, "beard notch wants support");
assert(bore_d > dowel_d, "bore is smaller than the dowel");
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
assert(spike_H < 256 && crest[1] < 256, "the set is taller than the bed");
assert(dowel_len > socket_h + collar_z, "dowel is shorter than the two sockets");
assert(glue_out[0] - notch_r >= 12, "sole face is short");
assert(edge_c[4][0] - belly_c[3][0] >= 4 * line, "hook tip is under four lines");
assert(edge_c[4][1] == belly_c[3][1], "hook tips are not level");
assert(beard_min_x > notch_l, "hooks meet under the eye");
assert(horn[0] > collar_front, "horn sits inside the eye");
assert(horn[0] < dt_back_x && dt_back_x <= crest[0],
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
assert(blade_y1 + blade_short <= spike_far - 4,
    "blade meets the spike on the bed");
assert(-spike_y - flat_r >= cheek_out + 4, "spike meets the head on the bed");

module side_profile() {
    // X to the right, Y up. Rotated later so Y becomes Z.
    // The hooks are part of this outline. The seams cut them off later.
    polygon(head_profile);
}

module silhouette() {
    // Profile thickness is the eye width. The envelope cuts it back.
    rotate([90, 0, 0])
        linear_extrude(cheek, center = true)
            side_profile();
}

module slab(x, hy) {
    // Tall enough to cover the hooks below the sole and the crest.
    translate([x, 0, 40])
        cube([0.8, hy * 2, 320], center = true);
}

module envelope() {
    // Stations taper the cheeks. Each pair is a straight facet.
    // The eye stays full width. Both edges come down to the blunt tip.
    stations = [
        [-edge_max_x - 0.4, edge_t / 2],
        [-notch_r, edge_t / 2],
        [-notch_x, seam_hy],
        [-joint_in_x, joint_in_hy],
        [-collar_front, cheek / 2],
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

module langets() {
    // Straps on the cheeks, below the screws, standing on the bed.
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
    top = 60;
    bot = 46;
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

module body_core() {
    intersection() {
        silhouette();
        envelope();
    }
}

module outboard(sign = 1) {
    // Everything past the vertical seam goes with that blade.
    x0 = sign > 0 ? seam_x : -seam_x - 300;
    translate([x0, -50, -140])
        cube([300, 100, 400]);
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

module socket_pos() {
    // +X socket. Open through the top and through the seam. The floor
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

module tail_pos() {
    // Same trapezoid, 0.2 mm small, one layer off the floor.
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

module socket(sign = 1) {
    // Y is the same on both bits. The ramp climbs toward +Y.
    if (sign > 0)
        socket_pos();
    else
        mirror([1, 0, 0])
            socket_pos();
}

module tail(sign = 1) {
    if (sign > 0)
        tail_pos();
    else
        mirror([1, 0, 0])
            tail_pos();
}

module blade_plate(sign = 1) {
    // Assembly pose. The seam face meets the head. The tail sticks
    // through that face into the socket.
    difference() {
        union() {
            intersection() {
                body_core();
                outboard(sign);
            }
            tail(sign);
        }
        diamond(86, 62, 10);
        diamond(-86, 62, 10);
    }
}

module blade_laid(sign = 1) {
    // Screw cheek on the bed. The root is thickest, so that face is
    // down and the thin edge is up. The tail is raised off that face.
    // The edge and the tail want PLA support interface.
    translate([0, 0, cheek_y])
        rotate([90, 0, 0])
            mirror([0, 1, 0])
                blade_plate(sign);
}

module blade_parked(sign = 1) {
    // Length along X, short side along Y, sitting on Y = 0 and X = 0.
    dy = sign > 0 ? -dt_back_x : edge_max_x;
    translate([beard_drop, dy, 0])
        rotate([0, 0, 90])
            blade_laid(sign);
}

module head() {
    difference() {
        union() {
            difference() {
                body_core();
                outboard(1);
                outboard(-1);
            }
            langets();
        }
        head_bore();
        socket(1);
        socket(-1);
        rune();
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
    // on the dowel, and the point then faces the ground.
    y = -flat_r + 0.3;
    hull() {
        translate([-5, y, 26])
            cube([1.2, 1.0, 1.2], center = true);
        translate([0, y, 38])
            cube([1.2, 1.0, 1.2], center = true);
    }
    hull() {
        translate([5, y, 26])
            cube([1.2, 1.0, 1.2], center = true);
        translate([0, y, 38])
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
            translate([part == "both" ? seam_x : 0, 0, 0])
                head();
        if (part == "spike" || part == "both")
            translate([part == "both" ? seam_x : 0, part == "both" ? spike_y : 0, 0])
                queue();
        if (part == "beard" || part == "both") {
            yA = part == "both" ? blade_y1 : 0;
            yB = part == "both" ? blade_y2 : blade_short + bed_gap;
            translate([0, yA, 0])
                blade_parked(1);
            translate([0, yB, 0])
                blade_parked(-1);
        }
    }
}

module assembly() {
    // Haft. Spike caps the bottom, head sits at the top.
    // The spike is turned point-down. This is preview only.
    dowel_z0 = spike_H - socket_h;
    color([0.45, 0.28, 0.14])
        translate([0, 0, dowel_z0])
            cylinder(d = dowel_d, h = dowel_len, $fn = 64);
    color([0.45, 0.48, 0.52]) {
        if (part == "head" || part == "both" || part == "beard")
            translate([0, 0, dowel_z0 + dowel_len - collar_z]) {
                head();
                if (part == "both" || part == "beard") {
                    blade_plate(1);
                    blade_plate(-1);
                }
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
