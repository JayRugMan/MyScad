// Open saltwater cell for diluted Great Salt Lake water.
// One printed container. Load it as a magnesium cell or as a zinc cell.
// Do not put magnesium and zinc in the same container. In one bath the
// magnesium is eaten away protecting the zinc, and the zinc does no work.
//
// Sheet stock, all 24 gauge, 0.5 mm:
//   4 magnesium, 100 x 100 mm
//   10 zinc, 100 x 100 mm
//   6 copper sheets, 4 inch squares (101.6 mm). Shear each to 100 x 100 mm.
//   one copper roll, 100 mm wide and just over 800 mm long.
//   Cut eight 100 mm pieces. What is left is short of another sheet.
//
// After cutting, that is 14 copper pieces (6 sheets + 8 from the roll)
// and 14 anode sheets (4 magnesium + 10 zinc).
//
// One container holds 4 anode sheets and 4 copper sheets, one for one.
// The row starts on the anode. Print it three times:
//   one cell loaded with the 4 magnesium and 4 copper
//   two cells loaded with 4 zinc and 4 copper each
// Two zinc sheets and two copper pieces stay out as replacements.
// `anode` only recolors the preview. All three prints are the same plastic.
//
// Faces of neighboring sheets are 4 mm apart. An end sheet sits 4 mm
// off the wall. The whole sheet is under the fill line. A lead leaves
// above the water. Anode leads join one bus. Copper leads join the other.
//
// The lid keeps splash in. It covers the opening down to the slide
// clearance. A notch beside each lip is the hole the hook passes through
// when the lid comes off. Each vent turns a corner inside the lid,
// so hydrogen can leave and nothing can fall straight in.
// Drop the lid in, then slide it 4 mm under the lips until it stops.
// A ramp under one lip clicks into a groove so the lid stays put.
// The lips are clear of the dovetails, so a cell can be added with the lid on.
// Cells slide together on dovetails: socket on the front, rail on the back.
// The lid does not cover the joint.
//
// The parts are PETG. Where the slicer adds supports, the support
// material is PLA. PLA does not weld to PETG, so those supports break off.
// The shape is meant to need none: 45° lips, an open top on every pocket,
// and a sloped dovetail rail.
// 0.4 mm nozzle, 0.2 mm layers, 5 perimeters, 6 bottom layers.
// Print the cell standing on its base.
// Print the lid with the water face on the bed and the thumb bar up.
//
// part: "cell" is the container. "lid" is the lid alone.
// "assembly" sets the container and one lid on the floor, side by side.
// Nothing is installed on that container. That pair is the solid to export.
// A second cell sits in front with its lid fitted. That pair, the sheets,
// the leads, and the water are preview only.
part = "assembly"; // [cell, lid, assembly]
anode = "magnesium"; // [magnesium, zinc]

// Every sheet is cut to this size. The 4 inch copper is 101.6 mm
// and has to be sheared down. The roll is already 100 mm wide.
sheet_w = 100;
sheet_h = 100;
sheet_t = 0.5;

// Anode sheets in this container. Copper matches that count.
// The row is anode, copper, anode, copper.
anode_sheets = 4;

// Groove the sheet drops into. Wider than the sheet, centered on it.
slot_play = 1.0;    // 0.5 mm of spare on each face
slot_depth = 4.5;   // how far each end wall captures the sheet
slide_clear = 1.2;  // spare length between the bottoms of the end grooves

// Water between sheet faces, and between an end sheet and the wall.
face_gap = 4;

// Water above the top edge of a full-height sheet.
cover = 8;

// Plastic. The side walls are thick enough for a dovetail that
// does not break into the water.
side_wall = 8;
end_wall = 8;       // walls that hold the sheet grooves
floor_t = 4;
floor_groove = 1.6; // register for the bottom edge of each sheet
bed = 256;
layer_h = 0.2;

// Dovetail. The socket opens through the top. The rail stops short of the rim.
dove_neck = 8;
dove_head = 13;
dove_depth = 4.5;
dove_clear = 0.4;
dove_z0 = 14;

// Lid. It drops in, then slides by `travel` until the plate sits on the
// ledges and under the hooks. The vent path jogs sideways inside the lid.
travel = 4;
lip_w = 4;
lip_proj = 2.4;     // 45° lip. Rise equals run, so it needs no support.
lid_t = 4.8;        // 1.2 roof + 2.4 gallery + 1.2 floor, all multiples of 0.4
play_top = 0.4;     // room between the lid and the hook
roof = 1.2;
floor_lid = 1.2;
vent_l = 16;
vent_w = 5;         // bridge across the vent gallery
vent_shift = 10;
fit = 0.35;         // slide clearance for a 0.4 mm nozzle, per side
lid_gap = 0.25;     // lid rests this far above the ledge

// A rib in each gap stops a sheet from bowing into its neighbor or the wall.
// 1.6 mm is four nozzle lines.
rib_t = 1.6;
rib_clear = 0.8;

// Lead notches above the fill. The sheet stays under water. The lead exits here.
notch_w = 3;
notch_above_fill = 4;

$fn = 32;

slot_w = sheet_t + slot_play;
copper_sheets = anode_sheets;
sheets = anode_sheets + copper_sheets;
fill_h = sheet_h - floor_groove + cover;

// Dry wall above the fill. Tall enough for a sheet tab to reach the
// notch, then the lid, then the hook. Rounded up to one layer.
// The 8 mm of water over the sheets is `cover`, not this.
lead_clear = notch_above_fill + sheet_t + fit;
freeboard_min = lead_clear + lip_proj - fit + play_top + lid_t;
freeboard = ceil(freeboard_min / layer_h - 1e-6) * layer_h;

inner_h = fill_h + freeboard;
slot_span = sheet_w + slide_clear;
inner_x = slot_span - 2 * slot_depth;
// One face gap at each wall, one between each pair of sheets, plus the sheets.
inner_y = (sheets + 1) * face_gap + sheets * sheet_t;
outer_x = inner_x + 2 * end_wall;
outer_y = inner_y + 2 * side_wall;
outer_z = inner_h + floor_t;

// Center of sheet i. The groove is centered on the same line.
pitch = face_gap + sheet_t;
function sheet_center_y(i) = side_wall + face_gap + sheet_t / 2 + i * pitch;
function sheet_y(i) = sheet_center_y(i) - slot_w / 2;
// Even sheets are anodes. The row starts on the anode.
function is_anode(i) = i % 2 == 0;

assert(anode_sheets >= 1, "anode_sheets must be at least 1");
assert(slot_w < pitch, "grooves run into each other");
assert(outer_x < bed && outer_y < bed && outer_z < bed,
       "Container exceeds the 256 mm bed");

echo(str("Outside ", outer_x, " x ", outer_y, " x ", outer_z, " mm"));
echo(str(anode, ": ", anode_sheets, " anode sheets, ",
         copper_sheets, " copper sheets"));
echo(str("face gap ", face_gap, " mm, sheet ", sheet_w, " x ", sheet_h,
         " x ", sheet_t, " mm"));
echo(str("Electrolyte at the fill line: ",
         inner_x * inner_y * fill_h / 1000, " ml"));
echo(str("Freeboard ", freeboard, " mm (water over the sheets is ", cover, " mm)"));

// The hook's 45° ends at the rim. The ledge is below the lid.
// At the plate's outer face the hook clears the lid by play_top.
z_hook0 = outer_z - lip_proj;
z_ledge = z_hook0 + fit - play_top - lid_gap - lid_t;
lid_z0 = z_ledge + lid_gap;
water_z = floor_t + fill_h;

echo(str("Ledge ", z_ledge, " mm, lid rests at ", lid_z0,
         " mm, thumb top ", lid_z0 + lid_t - 0.2 + 6.6, " mm"));
echo(str("Air under the lid ", lid_z0 - water_z, " mm"));
echo(str("Export part: ", part));

// Lips, clear of both dovetails. The 4 mm to the left of each lip is open,
// so the lid can drop, then slide under the hook. Positions follow the
// cavity and the dovetails, so a new sheet width does not leave them behind.
socket_half = dove_head / 2;
span_l0 = end_wall;
span_l1 = 24 - socket_half;
span_m0 = 24 + socket_half;
span_m1 = outer_x - 24 - socket_half;
span_r0 = outer_x - 24 + socket_half;
span_r1 = end_wall + inner_x;
lip_window = travel + lip_w;
mid_gap = (span_m1 - span_m0 - 2 * lip_window) / 3;
function lip_centered(a, b) = a + travel + (b - a - lip_window) / 2;
lip_xs = [
    lip_centered(span_l0, span_l1),
    span_m0 + mid_gap + travel,
    span_m0 + mid_gap + lip_window + mid_gap + travel,
    lip_centered(span_r0, span_r1)
];
// The ramp sits in the last part of one lip. The plate is the tab.
detent_lip = lip_xs[2];
detent_w = 2.2;
detent_x = detent_lip + lip_w - detent_w - 0.4;

assert(span_l1 - span_l0 >= lip_window, "no room for an end lip");
assert(span_r1 - span_r0 >= lip_window, "no room for an end lip");
assert(span_m1 - span_m0 >= 2 * lip_window, "no room for the middle lips");
assert(z_ledge - lip_proj >= water_z + 1, "lip meets the water");
assert(lid_z0 + lid_t + play_top <= z_hook0 + fit + 0.01, "lid hits the hook");
assert(lid_z0 >= water_z + lead_clear - 1e-6, "lid meets the lead tab");
function misses_socket(x0, x1, center) =
    x1 < center - socket_half || x0 > center + socket_half;
for (lx = lip_xs) {
    assert(misses_socket(lx - travel, lx + lip_w, 24), "lip hits the first dovetail");
    assert(misses_socket(lx - travel, lx + lip_w, outer_x - 24),
           "lip hits the second dovetail");
}

plate_x0 = end_wall + fit;
plate_y0 = side_wall + fit;
plate_w = inner_x + travel - fit - 0.4;
plate_d = inner_y - 2 * fit;
assert(outer_y / 2 - 11 - vent_w / 2 >= plate_y0, "vent leaves the lid");
assert(outer_y / 2 + 11 + vent_w / 2 <= plate_y0 + plate_d, "vent leaves the lid");

module dove_profile(neck, head, depth, y0) {
    polygon([
        [-neck / 2, y0],
        [ neck / 2, y0],
        [ head / 2, y0 + depth],
        [-head / 2, y0 + depth]
    ]);
}

// 45° wedge. Local X runs along the wall, Y into the cavity, Z up.
// The sloping face runs from the wall at the bottom to the tip at the top.
module lip_wedge(len) {
    rotate([0, 90, 0])
        linear_extrude(len)
            polygon([
                [0, 0],
                [-lip_proj, lip_proj],
                [-lip_proj, 0]
            ]);
}

// The rail starts partway up the back wall. Its underside slopes out
// so each layer steps less than the layer height.
// The socket and the rail share one taper. The rail is inset dove_clear
// across its width and stops 0.5 mm short of the socket floor. A shorter
// rail with the full head is wider than the socket at that depth, and binds.
module male_rails() {
    socket_run = dove_depth + 0.2;
    socket_rise = (dove_head - dove_neck) / 2;
    depth = socket_run - 0.5;
    neck = dove_neck - dove_clear;
    head = neck + 2 * (socket_rise / socket_run) * depth;
    z0 = dove_z0 + dove_clear;
    rise = depth * 1.25;
    rail_h = outer_z - dove_z0 - 1;
    for (x = [24, outer_x - 24])
        intersection() {
            translate([x, outer_y, z0])
                linear_extrude(rail_h)
                    dove_profile(neck, head, depth, -0.2);
            hull() {
                translate([x - dove_head, outer_y - 1, z0 - 1])
                    cube([dove_head * 2, 1.2, outer_z]);
                translate([x - dove_head, outer_y + depth, z0 + rise])
                    cube([dove_head * 2, 2, outer_z]);
            }
        }
}

// End pockets for the lid nose. Open through the rim, so there is no
// ceiling to bridge. The long-wall lips, not these pockets, hold the lid down.
module slide_cuts() {
    translate([end_wall - travel - 0.3, side_wall, lid_z0 - 0.3])
        cube([travel + 0.3, inner_y, outer_z - lid_z0 + 2]);
    translate([end_wall + inner_x, side_wall, lid_z0 - 0.3])
        cube([travel + 0.4, inner_y, outer_z - lid_z0 + 2]);
}

// Seat and hook on both long walls, at each lip. Added after the well
// is cut, so the cavity cube does not delete them.
module lid_lips() {
    seat_z = z_ledge - lip_proj;
    module pair(x, len) {
        translate([x, side_wall, seat_z])
            lip_wedge(len);
        translate([x, side_wall, z_hook0])
            lip_wedge(len);
        translate([x, side_wall + inner_y, seat_z])
            mirror([0, 1, 0])
                lip_wedge(len);
        translate([x, side_wall + inner_y, z_hook0])
            mirror([0, 1, 0])
                lip_wedge(len);
    }
    // Inset so a dropped plate, one travel to the left, is clear of the lip.
    for (lx = lip_xs)
        pair(lx + 0.3, lip_w - 0.4);
}

// Start of each water gap: before the first sheet, between sheets, and
// after the last sheet. The rib stands in that 4 mm, clear of both faces.
function gap_y(i) = i == 0 ? side_wall : sheet_center_y(i - 1) + sheet_t / 2;

module container() {
    difference() {
        union() {
            cube([outer_x, outer_y, outer_z]);
            male_rails();
        }

        translate([end_wall, side_wall, floor_t])
            cube([inner_x, inner_y, inner_h + 1]);

        for (i = [0 : sheets - 1]) {
            y = sheet_y(i);
            for (x = [end_wall - slot_depth, end_wall + inner_x])
                translate([x, y, floor_t - floor_groove])
                    cube([slot_depth, slot_w, inner_h + floor_groove + 1]);
            translate([end_wall - slot_depth, y, floor_t - floor_groove])
                cube([slot_span, slot_w, floor_groove + 0.01]);
        }

        for (x = [24, outer_x - 24])
            translate([x, 0, dove_z0])
                linear_extrude(outer_z - dove_z0 + 1)
                    dove_profile(dove_neck, dove_head, dove_depth + 0.2, -0.2);

        leads();
        bus_seat();
        marks();
        slide_cuts();
    }

    lid_lips();

    // Ramp on the ledge. Low on the side the plate approaches, tall where
    // the groove drops over it. Fused into the ledge.
    ramp_d = lip_proj - fit;
    module detent_ramp(y) {
        hull() {
            translate([detent_x, y, z_ledge - 0.2])
                cube([0.35, ramp_d, 0.4]);
            translate([detent_x + detent_w - 0.35, y, z_ledge - 0.2])
                cube([0.35, ramp_d, 0.9]);
        }
    }
    detent_ramp(side_wall + fit);
    detent_ramp(side_wall + inner_y - lip_proj);

    rib_span = face_gap - 2 * rib_clear;
    for (i = [0 : sheets])
        for (k = [1, 2])
            translate([end_wall + inner_x * k / 3 - rib_t / 2,
                       gap_y(i) + rib_clear,
                       floor_t - 0.2])
                cube([rib_t, rib_span, fill_h + 0.2]);
}

// Notches above the fill line. The sheet stays under water. The lead exits here.
module leads() {
    z = floor_t + fill_h + notch_above_fill;
    h = outer_z - z + 1;
    for (i = [0 : sheets - 1]) {
        y = sheet_center_y(i) - notch_w / 2;
        x = is_anode(i) ? -1 : outer_x - end_wall - 0.6;
        translate([x, y, z])
            cube([end_wall + 1.6, notch_w, h]);
    }
}

// A shallow tick on each wide face is the fill line.
module marks() {
    tick_deep = 0.7;
    for (y = [-0.1, outer_y - tick_deep])
        translate([outer_x / 2 - 8, y, floor_t + fill_h - 0.8])
            cube([16, tick_deep + 0.1, 1.6]);
}

// A shallow seat on each end wall. One bus wire lies in it,
// above the water, and the sheet leads meet that wire.
// Anode bus is the end at x = 0. Copper bus is the other end.
// The groove starts at the notch floor and is open through the rim.
module bus_seat() {
    seat_d = 2.4;
    z = floor_t + fill_h + notch_above_fill;
    y_an0 = sheet_y(0) - 1;
    y_an1 = sheet_y(sheets - 2) + slot_w + 1;
    y_cu0 = sheet_y(1) - 1;
    y_cu1 = sheet_y(sheets - 1) + slot_w + 1;
    translate([-0.1, y_an0, z])
        cube([seat_d + 0.1, y_an1 - y_an0, outer_z - z + 1]);
    translate([outer_x - seat_d, y_cu0, z])
        cube([seat_d + 0.1, y_cu1 - y_cu0, outer_z - z + 1]);
}

// Locked position. One plate covers the opening. The notches sit one
// slide past the hooks. Shift the lid back by `travel` and each notch
// is on a hook, so the plate can lift off. The nose is in the far end pocket.
module lid_locked() {
    difference() {
        union() {
            translate([plate_x0, plate_y0, lid_z0])
                cube([plate_w, plate_d, lid_t]);

            // Thumb bar rises above the rim. It stays inside the opening
            // even when the lid is shifted back into the drop pockets.
            translate([end_wall + travel + fit, outer_y / 2 - 8, lid_z0 + lid_t - 0.2])
                cube([10, 16, 6.6]);
        }

        // Notch wider than the hook by 0.3 mm on each side, and 0.2 mm
        // past the hook tip, so the lift does not kiss the wedge.
        for (lx = lip_xs) {
            translate([lx + travel - 0.3, 0, lid_z0 - 1])
                cube([lip_w + 0.6, side_wall + lip_proj + 0.2, lid_t + 2]);
            translate([lx + travel - 0.3, side_wall + inner_y - lip_proj - 0.2, lid_z0 - 1])
                cube([lip_w + 0.6, outer_y, lid_t + 2]);
        }

        for (i = [-1, 0, 1]) {
            y = outer_y / 2 + i * 11 - vent_w / 2;
            outer_x0 = outer_x / 2 - vent_shift - vent_l / 2;
            inner_x0 = outer_x / 2 + vent_shift - vent_l / 2;
            translate([outer_x0, y, lid_z0 + lid_t - roof])
                cube([vent_l, vent_w, roof + 0.2]);
            translate([inner_x0, y, lid_z0 - 0.2])
                cube([vent_l, vent_w, floor_lid + 0.4]);
            translate([outer_x0, y - 0.3, lid_z0 + floor_lid - 0.1])
                cube([inner_x0 + vent_l - outer_x0, vent_w + 0.6, lid_t - roof - floor_lid + 0.2]);
        }

        // Groove the ramp clicks into. Deeper than the ramp is tall.
        translate([detent_x - 0.25, side_wall + fit - 0.1, lid_z0 - 0.1])
            cube([detent_w + 0.5, lip_proj + 0.3, 0.9]);
        translate([detent_x - 0.25, side_wall + inner_y - lip_proj - fit - 0.1, lid_z0 - 0.1])
            cube([detent_w + 0.5, lip_proj + 0.3, 0.9]);
    }
}

module lid_printable() {
    translate([0, 0, -lid_z0])
        lid_locked();
}

// Lid on the floor beside the cell. Water face down, thumb bar up.
// Clear of the container so the two stay separate in the STL.
module lid_on_floor() {
    translate([outer_x + 10 - (end_wall + fit), -(side_wall + fit), 0])
        lid_printable();
}

module preview() {
    sheet_x = end_wall - slot_depth + slide_clear / 2;
    sheet_z = floor_t - floor_groove;
    lead_d = 1.8;
    lead_z = floor_t + fill_h + notch_above_fill;
    // The bus crosses under the lid nose. It stays clear of that plate.
    bus_h = lid_z0 - lead_z - 0.05;
    anode_color = anode == "zinc" ? "gainsboro" : "silver";
    last_anode = sheets - 2;
    last_cu = sheets - 1;

    module parallel_bus(anode_side) {
        color(anode_side ? anode_color : "peru") {
            i0 = anode_side ? 0 : 1;
            i1 = anode_side ? last_anode : last_cu;
            y0 = sheet_center_y(i0) - lead_d / 2;
            y1 = sheet_center_y(i1) + lead_d / 2;
            bus_x = anode_side ? -lead_d + 0.6 : outer_x - 0.6;
            translate([bus_x, y0, lead_z])
                cube([lead_d, y1 - y0, bus_h]);
            // One terminal for the whole parallel group. Outside the wall.
            translate([bus_x, y0, lead_z])
                cube([lead_d, lead_d, 14]);

            for (i = [0 : sheets - 1]) {
                if (is_anode(i) == anode_side) {
                    y = sheet_center_y(i) - lead_d / 2;
                    x_sheet = anode_side ? sheet_x : sheet_x + sheet_w - lead_d;
                    translate([x_sheet, y, sheet_z + sheet_h - lead_d])
                        cube([lead_d, lead_d, lead_z - (sheet_z + sheet_h)]);
                    translate([min(x_sheet, bus_x), y, lead_z])
                        cube([abs(bus_x - x_sheet) + lead_d, lead_d, bus_h]);
                }
            }
        }
    }

    for (i = [0 : sheets - 1])
        color(is_anode(i) ? anode_color : "peru")
            translate([sheet_x,
                       sheet_center_y(i) - sheet_t / 2,
                       sheet_z])
                cube([sheet_w, sheet_t, sheet_h]);

    parallel_bus(true);
    parallel_bus(false);

    color([0.2, 0.45, 0.75, 0.35])
        translate([end_wall + 0.4, side_wall + 0.4, floor_t])
            cube([inner_x - 0.8, inner_y - 0.8, fill_h]);
}

if (part == "lid")
    lid_printable();
else if (part == "cell")
    container();
else {
    container();
    lid_on_floor();
    // Demo only. The lid here is fitted. It is not the lid on the floor.
    %translate([0, -outer_y, 0]) {
        color("olive") container();
        lid_locked();
    }
    %preview();
}
