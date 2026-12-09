/********************************************/
/*     NaCl / Great Salt Lake brine cell    */
/*               2026-12-05                 */
/********************************************/

// One cell. The long sides are the joint.
// Two dovetail tails on the -Y face, two sockets on the +Y face.
// They start about halfway up and stop at the lid ledge.
// The underside of each tail climbs at 60 degrees, and the socket
// floor matches it. Drop the next cell straight down onto the tails.
// The wires are separate from the joint. Run them however you want.
//
// Plates stand in slots cut into the short-end walls, up on a ledge,
// and stay under the fill line. There is no gap between the wall
// and the slots. The floor under the sheets is open so brine can
// move beneath them. Posts in each gap keep a bowed sheet off its neighbor.
// On -X the magnesium slots are deeper. On +X the copper slots are
// deeper. A sheet bottoms out, so the stagger is that extra depth.
// The slots stop below the top of the sheet by the jaw only.
// The rest of the vertical clip stands above the sheet, under the lid.
// Tie the four magnesium sheets to one wire, the four copper sheets
// to another. The wires leave through the two larger holes in the lid.
// Order from the -Y wall: Mg, Cu, Mg, Cu, Mg, Cu, Mg, Cu.
//
// The lid is a flat plate with a short closed stud over each hole.
// A slit in the outer face of a vent stud lets hydrogen out. A wider
// slit in each lead stud lets the wire out. The tops stay covered.
// This cell gives off hydrogen. Leave those slits open.
//
// Print PETG on the P1S. 0.40 mm lines, 0.20 mm layers, no supports.
// The socket wall is 8.4 mm, so 21 wall loops makes it solid. The tail
// wall is 4.0 mm. The short ends are the slot blocks, with 4.0 mm of
// plastic behind the deepest slot. The floor is 4.2 mm (21 bottom
// layers). The lid is 2.4 mm.
// Preview shows the loaded cell and, beside it, the parts to print.
// Render and STL export are only those print parts. Plates and brine
// are not in the export. part "body" or "lid" exports that piece alone.

/* [View] */
part = "assembly"; // [assembly, body, lid, printbed]
explode = 0; // [0:1:120] lift the closed cell's lid, mm
show_plates = true;
show_neighbor = true;

/* [Cell] */
plate_w = 100;
plate_h = 100;
plate_t = 0.5;
gap = 4;          // open space between two plate faces
under = 8;        // open brine under the sheets
cover = 8;        // brine above the top edge of every sheet
freeboard = 16;   // wall above the fill line. Room for the clip handle under the lid.

/* [Fit] */
fit = 0.40;       // lid in the rim, and clearance in the dovetails
line_w = 0.40;
layer_h = 0.20;

/* [Hidden] */

eps = 0.02;
thru = 1;
$fn = 40;

n_plates = 8;
pitch = gap + plate_t;

// Two tails on -Y, two sockets on +Y. Only the socket wall is thick.
dove_d = 4;
dove_neck = 8;
dove_tip = 14;
wall_m = 10 * line_w;
wall_f = dove_d + fit + wall_m;
floor_t = 21 * layer_h;
lip = 4 * line_w;
lid_t = 12 * layer_h;

side_clear = 4;
// Shallow slot still stops the sheet. The home slot is deeper by
// stagger. The 6 mm figure was set for a 5.1 mm wide jaw, which
// is not the clip in hand. These are Home Depot clips, about 33 mm
// long, with about 10.5 mm on the sheet. Their width is unmeasured.
// The clip stands vertical. The slot stops 12 mm short of the sheet
// top, which still clears that bite. The other 22.5 mm stands above
// the sheet, and the current freeboard does not cover it.
capture = 3.2;
stagger = 6;
deep = capture + stagger;
clip_clear = 12;
skin = wall_m;
end_wall = deep + skin;
stack = (n_plates - 1) * pitch + plate_t;
cav_x = plate_w - deep - capture;
cav_y = stack + 2 * side_clear;
cav_hx = cav_x / 2;
cav_hy = cav_y / 2;

outer_x = cav_x + 2 * end_wall;
outer_hx = outer_x / 2;
// Male face is -Y. Socket face is +Y. The well stays centered.
y_m = -(cav_hy + wall_m);
y_f = cav_hy + wall_f;
outer_y = y_f - y_m;

plate_z = floor_t + under;
plate_top = plate_z + plate_h;
fill_z = plate_top + cover;
rim_z = fill_z + freeboard;
ledge_z = rim_z - lid_t;

// Joint runs from mid-height up to the lid ledge. The ramp is 60 degrees
// from the bed. A 45 degree face still gets supports when the slicer
// threshold is 45, and the widening tip is flatter than the front edge.
dove_z0 = rim_z / 2;
dove_rise = 7;
socket_rise = (dove_d + fit) * dove_rise / dove_d;

slot_w = 1.2;

// Tails sit in from the short ends so the corner stays solid.
dove_span = outer_hx - 12 - dove_tip / 2;

// Square post in the gap. Clearance is split to either side of it.
sep_n = 3;
sep = min(3.2, gap - 0.8);

rabbet_x = outer_x - 2 * lip;
rabbet_y0 = y_m + lip;
rabbet_y1 = y_f - lip;
rabbet_y = rabbet_y1 - rabbet_y0;
lid_x = rabbet_x - 2 * fit;
lid_y = rabbet_y - 2 * fit;
lid_hx = lid_x / 2;
lid_y0 = rabbet_y0 + fit;

// Next cell sits on the +Y side, dropped onto the tails.
dock = outer_y;

function plate_y(i) = (i - (n_plates - 1) / 2) * pitch;
// Even sheets are magnesium and sit toward -X. Odd sheets are copper.
function plate_shift(i) = (i % 2 == 0 ? -1 : 1) * stagger / 2;
function plate_x0(i) = plate_shift(i) - plate_w / 2;
function plate_x1(i) = plate_shift(i) + plate_w / 2;

liquid_h = fill_z - floor_t;
post_h = plate_top - floor_t;
post_ml = (n_plates - 1) * sep_n * sep * sep * post_h / 1000;
// The open tops of the slots are in the brine. The sheets cross
// the whole well, so only the well width of each sheet is subtracted.
pocket_ml = 2 * deep * cav_y * (cover + clip_clear) / 1000;
brine_ml = cav_x * cav_y * liquid_h / 1000
    - n_plates * cav_x * plate_h * plate_t / 1000
    - post_ml
    + pocket_ml;

echo(str("Body mm: ", outer_x, " x ", outer_y, " x ", rim_z));
echo(str("Tail wall mm: ", wall_m, "   socket wall mm: ", wall_f));
echo(str("Floor mm: ", floor_t));
echo(str("Dovetail z: ", dove_z0, " up to lid ledge ", ledge_z));
echo(str("Face gap mm: ", gap, "   post mm: ", sep));
echo(str("Slot stagger mm: ", stagger, "   clip edge mm: ", clip_clear));
echo(str("Sheet top to lid underside mm: ", ledge_z - plate_top));
echo(str("End wall mm: ", end_wall));
echo(str("Brine under the sheets mm: ", under));
echo(str("Brine over the sheets mm: ", fill_z - plate_top));
echo(str("Brine to the fill line, about mL: ", brine_ml));


// ---------- body ----------

module shell() {
    difference() {
        translate([-outer_hx, y_m, 0])
            cube([outer_x, outer_y, rim_z]);
        translate([-cav_hx, -cav_hy, floor_t])
            cube([cav_x, cav_y, rim_z]);
        // Step the lid sits in.
        translate([-rabbet_x / 2, rabbet_y0, ledge_z])
            cube([rabbet_x, rabbet_y, lid_t + thru]);
        // Fill line on both short ends. The long faces carry the joint.
        for (s = [-1, 1])
            translate([s * outer_hx - (s > 0 ? 0.7 : 0), y_m + 3, fill_z - 0.6])
                cube([0.7, outer_y - 6, 1.2]);
    }
}

// One slot in an end wall. s is -1 on the magnesium end, +1 on the copper end.
// The cut starts just inside the well and stops at the slot bottom.
module end_slot(s, depth, y) {
    z1 = plate_top - clip_clear;
    x_in = s * cav_hx - s * 0.2;
    x_back = s * cav_hx + s * depth;
    translate([min(x_in, x_back), y - slot_w / 2, plate_z])
        cube([abs(x_back - x_in), slot_w, z1 - plate_z + 0.2]);
    // Wider mouth so the sheet finds the slot.
    translate([min(x_in, x_back), y - (slot_w + 1.2) / 2, z1 - 4])
        cube([abs(x_back - x_in), slot_w + 1.2, 4.4]);
}

module slots() {
    z1 = plate_top - clip_clear;
    // Above the slots the whole end is open back to the deep bottom,
    // so a clip can reach the sheet. The skin behind that stays shut.
    for (s = [-1, 1]) {
        x_in = s * cav_hx - s * 0.2;
        x_back = s * cav_hx + s * deep;
        translate([min(x_in, x_back), -cav_hy, z1])
            cube([abs(x_back - x_in), cav_y, rim_z - z1 + thru]);
    }
    for (i = [0 : n_plates - 1]) {
        y = plate_y(i);
        anode = (i % 2 == 0);
        // -X is deep for magnesium. +X is deep for copper.
        end_slot(-1, anode ? deep : capture, y);
        end_slot(1, anode ? capture : deep, y);
    }
}

// Local +Y is the wide tip. root is how far the narrow end sits
// back from the outer face, into the wall.
module dovetail(extra, h, root = 0.4) {
    neck = dove_neck + 2 * extra;
    tip = dove_tip + 2 * extra;
    depth = dove_d + extra;
    linear_extrude(h)
        polygon([
            [-neck / 2, -root],
            [ neck / 2, -root],
            [ tip / 2, depth],
            [-tip / 2, depth]
        ]);
}

// Buried neck only. The ramp hulls from this out to the full tail.
module tail_root(h) {
    linear_extrude(h)
        polygon([
            [-dove_neck / 2, -wall_m / 2],
            [ dove_neck / 2, -wall_m / 2],
            [ dove_neck / 2, 0],
            [-dove_neck / 2, 0]
        ]);
}

// A nick through the socket face, so the floor slope starts at the surface.
module socket_nick(h) {
    neck = dove_neck + 2 * fit;
    linear_extrude(h)
        polygon([
            [-neck / 2, -0.6],
            [ neck / 2, -0.6],
            [ neck / 2, 0.4],
            [-neck / 2, 0.4]
        ]);
}

module dove_joint() {
    // Both tails on the thin -Y wall. They stop at the lid ledge.
    h_full = ledge_z - (dove_z0 + dove_rise);
    for (x = [-dove_span, dove_span]) {
        translate([x, y_m, dove_z0 + dove_rise])
            mirror([0, 1, 0])
                dovetail(0, h_full, wall_m / 2);
        hull() {
            translate([x, y_m, dove_z0])
                mirror([0, 1, 0])
                    tail_root(0.2);
            translate([x, y_m, dove_z0 + dove_rise])
                mirror([0, 1, 0])
                    dovetail(0, 0.2, wall_m / 2);
        }
    }
}

module dove_cut() {
    // Sockets match the tails. The floor climbs at the same angle.
    // The cut stays open through the rim so a tail can slide down past the lip.
    z_full = dove_z0 + socket_rise;
    for (x = [-dove_span, dove_span]) {
        translate([x, y_f, z_full])
            mirror([0, 1, 0])
                dovetail(fit, rim_z - z_full + thru);
        hull() {
            translate([x, y_f, dove_z0])
                mirror([0, 1, 0])
                    socket_nick(0.2);
            translate([x, y_f, z_full])
                mirror([0, 1, 0])
                    dovetail(fit, 0.2);
        }
    }
}

module separators() {
    // Three posts per gap, where the two metals face each other.
    // They stand on the floor so they print, and they run the full
    // height of the sheet. Brine goes around them.
    y_clear = (gap - sep) / 2;
    x0 = plate_x0(1);
    x1 = plate_x1(0);
    for (i = [0 : n_plates - 2]) {
        y0 = plate_y(i) + plate_t / 2 + y_clear;
        for (t = [0.22, 0.5, 0.78])
            translate([x0 + t * (x1 - x0) - sep / 2, y0, floor_t])
                cube([sep, sep, post_h]);
    }
}

module end_marks() {
    d = 0.8;
    // - by the magnesium lead, + by the copper lead.
    translate([-outer_hx - thru, -5, fill_z + 4])
        cube([d + thru, 10, 2.4]);
    translate([outer_hx - d, -5, fill_z + 4])
        cube([d + thru, 10, 2.4]);
    translate([outer_hx - d, -1.2, fill_z + 1.2])
        cube([d + thru, 2.4, 8]);
}

module cell_body() {
    difference() {
        union() {
            shell();
            separators();
            dove_joint();
        }
        slots();
        dove_cut();
        end_marks();
    }
}


// ---------- lid ----------
// Underside at z = 0. Each hole rises into a closed stud. The slit is
// in the outer face, so the top stays covered and the opening is to the side.

vent_bore = 3.2;
vent_wall = 4 * line_w;
vent_h = 8;
vent_roof = 8 * layer_h;
vent_sill = 2;
vent_slit = 2.4;

lead_bore = 4;
lead_wall = 4 * line_w;
lead_h = 12;
lead_roof = 10 * layer_h;
lead_sill = 2;
lead_slit = 6.4;
// Over the open end, inboard of the lid edge so the stud sits on the plate.
lead_x = 46;

module cell_lid() {
    difference() {
        union() {
            translate([-lid_hx, lid_y0, 0])
                cube([lid_x, lid_y, lid_t]);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx * 24, sy * 14, lid_t])
                    cylinder(h = vent_h, r = vent_bore + vent_wall);
            for (s = [-1, 1])
                translate([s * lead_x, 0, lid_t])
                    cylinder(h = lead_h, r = lead_bore + lead_wall);
        }
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * 24, sy * 14, -thru])
                cylinder(h = lid_t + vent_h - vent_roof + thru, r = vent_bore);
            translate([sx * 24, sy * 14, lid_t + vent_sill])
                rotate([0, 0, atan2(sy * 14, sx * 24) - 90])
                    translate([-vent_slit / 2, vent_bore - 0.2, 0])
                        cube([
                            vent_slit,
                            vent_wall + 0.6,
                            vent_h - vent_roof - vent_sill
                        ]);
        }
        for (s = [-1, 1]) {
            translate([s * lead_x, 0, -thru])
                cylinder(h = lid_t + lead_h - lead_roof + thru, r = lead_bore);
            x0 = s * (lead_bore - 0.2);
            x1 = s * (lead_bore + lead_wall + 0.4);
            translate([min(x0, x1), -lead_slit / 2, lid_t + lead_sill])
                cube([
                    abs(x1 - x0),
                    lead_slit,
                    lead_h - lead_roof - lead_sill
                ]);
        }
    }
}


// ---------- preview ----------

module plates() {
    for (i = [0 : n_plates - 1]) {
        color(i % 2 == 0 ? [0.78, 0.80, 0.83] : [0.82, 0.42, 0.18])
            translate([plate_x0(i), plate_y(i) - plate_t / 2, plate_z])
                cube([plate_w, plate_t, plate_h]);
    }
}

module water() {
    color([0.25, 0.45, 0.55, 0.35])
        difference() {
            translate([-cav_hx + 0.6, -cav_hy + 0.6, floor_t])
                cube([cav_x - 1.2, cav_y - 1.2, liquid_h]);
            plates();
            separators();
        }
}

// Window in the tail wall, between the two tails.
module section_box() {
    half = dove_span - dove_tip / 2 - 3;
    y0 = y_m - 0.4;
    y1 = -(cav_hy - 0.3);
    translate([-half, y0, floor_t])
        cube([2 * half, y1 - y0, rim_z - floor_t]);
}

module loaded_cell(do_cut) {
    color([0.62, 0.66, 0.64])
        difference() {
            cell_body();
            if (do_cut)
                section_box();
        }
    // The cutaway is open, so the sheets and brine stay visible.
    // The closed cell wears the lid and skips what the lid would hide.
    if (do_cut) {
        if (show_plates)
            difference() {
                plates();
                section_box();
            }
        difference() {
            water();
            section_box();
        }
    } else
        translate([0, 0, ledge_z + explode])
            color([0.38, 0.46, 0.44])
                cell_lid();
}

module study() {
    loaded_cell(true);
    if (show_neighbor)
        translate([0, dock, 0])
            loaded_cell(false);
}

// Printed body and lid, turned so the lid sits beside the body.
module print_copy() {
    margin = 8;
    bed_x1 = margin + outer_x;
    translate([outer_hx + 30 - margin, (margin + bed_x1) / 2, 0])
        rotate([0, 0, -90])
            printbed();
}

module printbed() {
    margin = 8;
    bed_gap = 12;
    // Tails hang past the -Y face. Park those tips on the margin.
    body_y = margin - y_m + dove_d;
    color([0.62, 0.66, 0.64])
        translate([margin + outer_hx, body_y, 0])
            cell_body();
    color([0.38, 0.46, 0.44])
        translate([
            margin + lid_hx,
            body_y + y_f + bed_gap - lid_y0,
            0
        ])
            cell_lid();
}

module print_export() {
    if (part == "body")
        cell_body();
    else if (part == "lid")
        cell_lid();
    else
        printbed();
}

if ($preview) {
    study();
    print_copy();
} else
    print_export();
