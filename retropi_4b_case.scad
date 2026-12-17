/* RetroPie case for a Raspberry Pi 4 Model B and the fan board in
   fanHat_pi4B_TOP.jpg and fanHat_pi4B_SIDE.jpg.

   PLA Matte. Pick the color in the slicer. The case stays the default
   OpenSCAD color so the preview matches the screen.

   Bambu Lab P1S, 0.4 mm nozzle, 0.20 mm layers, 0.40 mm lines.
   No supports. Do not scale it in the slicer.

   F5 shows the closed case with the Pi and the fan board.
   F6 and the STL are the base and the lid, side by side, ready to print.

   The lid matches the base outline and corner radius. The lip sits
   inside the walls. One snap on the SD wall and one on the USB wall
   hold it on. A finger scoop in the GPIO wall is how it comes off.
   The vents are flame slits, pointed at both ends. Each group shares
   one wave, so the slits stay parallel. The SD and GPIO flames are
   longer. The GPIO row splits around the finger scoop.

   The USB and ethernet side goes into the case first. The power, HDMI,
   and audio shells swing in on that edge, so their grooves arch toward
   the USB side and stay open at the top of the wall. The microSD card
   goes in afterwards. Its slot is open through the bottom of the case.

   Board outline, holes, and ports are the Raspberry Pi mechanical
   drawing dated 20 May 2019. That drawing does not give the PCB
   thickness. This file uses 1.6 mm.

   The fan board uses three mounting holes. The hole by the audio
   jack does not hold it. Risers, Pi, hat, and fan together are just
   over 24 mm. With the lid on, the cavity from the floor to the
   underside of the lid is 26 mm, unless the printed lip needs more
   room to clear the USB jacks. The lid itself is the one already printed.
   The Pi sits on 4.75 mm spacers that are already on hand.
   The spacer diameter is not measured, so the floor under them is flat.
*/

/* printer ---------------------------------------------------------- */

layer_h = 0.20;
line_w  = 0.40;

/* Pi 4, from the mechanical drawing ------------------------------- */

pcb_x   = 85;
pcb_y   = 56;
pcb_z   = 1.6;     // drawing does not dimension this
pcb_r   = 3;
hole_d  = 2.7;     // bore in the PCB
hole_inset = 3.5;
hole_dx = 58;      // centres, along the 85 mm side
hole_dy = 49;      // centres, along the 56 mm side

// Hole by the audio jack. The fan board does not use this one.
audio_hole = [hole_inset + hole_dx, hole_inset]; // 61.5, 3.5

// The three holes the fan board stands on.
fan_holes = [
    [hole_inset, hole_inset],                         //  3.5,  3.5  power corner
    [hole_inset, hole_inset + hole_dy],               //  3.5, 52.5  GPIO / SD
    [hole_inset + hole_dx, hole_inset + hole_dy]      // 61.5, 52.5  GPIO / ethernet
];

/* stack ------------------------------------------------------------ */

floor_z   = 2.75;            // bottom of the case
wall      = 8 * line_w;     // 3.2
case_r    = 3.2;            // outer corner. The inner corner is half of this.
board_gap = 2 * line_w;     // around the PCB. Not a measured fit.
riser_h   = 4.75;   // spacers already on hand
hat_pcb_z = 1.6;
fan_size  = 30;     // frame, from the top photo against the hole spacing
// Floor surface to the top of the fan. Just over 24 mm.
stack_h    = 24.2;
// Cavity from the floor surface up to the lid.
interior_h = 26;
// Preview block only. The measurement is stack_h, not this split.
fan_z = 6;

// Centre of the fan on the Pi, from fanHat_pi4B_TOP.jpg.
// The photo is not square-on. Treat this as about 2 mm.
fan_cx = 22.7;
fan_cy = 27.0;

lid_z   = 2.4;
// Matches the printed lid. The lip, snaps, and outline stay at these
// sizes so that lid fits this base.
lip_h   = 4.0;
lip_t   = 1.6;
lip_gap = 0.4;      // slide fit of the lip inside the wall. Not a measured fit.
// Vertical bicone. The waist is the widest circle, so the lid has to
// flex the wall to pass it. 60° from the bed prints without supports.
// snap_bite is how far the waist enters the wall. Not a measured fit.
snap_bite = 0.4;
snap_rise = 60;
snap_h    = lip_h / 2;
snap_r    = snap_h / tan(snap_rise);

// USB and Ethernet openings. No PLA Matte port fit has been printed yet.
port_gap  = 1.2;
// Power and HDMI holes are the cable boot plus this much.
boot_clear = 0.1;
// Male audio boot. The opening is at least this wide and this tall.
audio_boot = 9.5;
// Plastic between an opening and the flame tips above it.
vent_gap = 2.4;
// Extra on each side of a power-wall groove. Not a measured fit.
groove_clear = 1.0;
// Swing about the USB edge, in degrees. Past this the HDMI grooves
// would meet, so the shifted groove runs straight up to the rim.
groove_swing = 30;
m25_hole  = 2.8;    // screw holes through the bottom

/* derived ---------------------------------------------------------- */

pcb_bottom = floor_z + riser_h;
pcb_top    = pcb_bottom + pcb_z;
// Floor surface to the underside of the lid. The plate sits above that.
wall_for_cavity = ceil((floor_z + interior_h) / layer_h) * layer_h;
// The printed lip hangs lip_h below the wall top. The stacked USB
// shells are 16 mm above the PCB. One line of air over them.
usb_jack_z = 16;
wall_for_lip = ceil((pcb_top + usb_jack_z + line_w + lip_h) / layer_h) * layer_h;
wall_z = max(wall_for_cavity, wall_for_lip);
fan_top    = floor_z + stack_h;
hat_gap    = fan_top - pcb_top - hat_pcb_z - fan_z;
hat_bottom = pcb_top + hat_gap;

pi_ox = wall + board_gap;
pi_oy = wall + board_gap;
case_x = pi_ox + pcb_x + board_gap + wall;
case_y = pi_oy + pcb_y + board_gap + wall;

sample_gap = 20;
sample_x   = case_x;

/* parts ------------------------------------------------------------ */

module rounded_box(sx, sy, sz, r) {
    hull()
        for (px = [r, sx - r], py = [r, sy - r])
            translate([px, py, 0])
                cylinder(r = r, h = sz, $fn = 48);
}

module pi_plate() {
    linear_extrude(pcb_z)
        difference() {
            hull()
                for (px = [pcb_r, pcb_x - pcb_r], py = [pcb_r, pcb_y - pcb_r])
                    translate([px, py])
                        circle(r = pcb_r, $fn = 48);
            for (h = concat(fan_holes, [audio_hole]))
                translate(h)
                    circle(d = hole_d, $fn = 32);
        }
}

// Port boxes use the drawing extents. Z is the height above the PCB.
module pi_board() {
    color("green") pi_plate();
    color("black") translate([7.10, 50.00, pcb_z]) cube([50.8, 5.0, 8.5]);
    color("silver") {
        translate([6.88, -1.25, pcb_z]) cube([8.65, 7.40, 3.2]);          // USB-C
        translate([22.40, -1.43, pcb_z]) cube([7.20, 7.95, 3.0]);          // micro HDMI 0
        translate([35.90, -1.43, pcb_z]) cube([7.20, 7.95, 3.0]);          // micro HDMI 1
        translate([50.50, 0, pcb_z]) cube([7.0, 12.5, 6.0]);               // audio body
        translate([51.0, -2.50, pcb_z]) cube([6.0, 2.50, 6.0]);            // audio barrel
        translate([70.30, 1.65, pcb_z]) cube([17.70, 13.92, 16.0]);        // USB 2 stack
        translate([70.50, 20.43, pcb_z]) cube([17.50, 13.82, 16.0]);       // USB 3 stack
        translate([66.65, 37.99, pcb_z]) cube([21.35, 15.52, 13.5]);       // ethernet
    }
    // microSD hangs under the board and sticks out the SD edge.
    color("silver") translate([-2.27, 22.11, -1.4]) cube([15.4, 11.99, 1.4]);
}

module fan_hat() {
    color("steelblue")
        translate([0, 0, hat_bottom])
            linear_extrude(hat_pcb_z)
                hull() {
                    // Ears stay inside the Pi outline. The photo tabs end at the holes.
                    for (h = fan_holes)
                        translate(h)
                            circle(r = 4, $fn = 32);
                    translate([fan_cx - fan_size / 2, fan_cy - fan_size / 2])
                        square([fan_size, fan_size]);
                }
    color("dimgray")
        translate([fan_cx - fan_size / 2, fan_cy - fan_size / 2, hat_bottom + hat_pcb_z])
            cube([fan_size, fan_size, fan_z]);
    color("black")
        translate([fan_cx, fan_cy, hat_bottom + hat_pcb_z + fan_z - 0.8])
            cylinder(d = 28, h = 1, $fn = 48);
}

module reference_parts() {
    translate([pi_ox, pi_oy, pcb_bottom]) {
        pi_board();
        fan_hat();
        // Posts under the fan board. Hardware, not printed.
        color("gray")
            for (h = fan_holes)
                translate([h[0], h[1], pcb_z])
                    cylinder(d = 6, h = hat_gap, $fn = 24);
    }
    // 4.75 mm spacers under the Pi. Diameter is a stand-in.
    color("gray")
        for (h = concat(fan_holes, [audio_hole]))
            translate([pi_ox + h[0], pi_oy + h[1], floor_z])
                cylinder(d = 6, h = riser_h, $fn = 24);
}

module screw_holes() {
    for (h = concat(fan_holes, [audio_hole]))
        translate([pi_ox + h[0], pi_oy + h[1], -0.1])
            cylinder(d = m25_hole, h = floor_z + 0.2, $fn = 32);
}

// One opening. Coordinates are millimetres on the case.
module opening(x, y, z, sx, sy, sz) {
    translate([x, y, z]) cube([sx, sy, sz]);
}

// Boot opening, centered on the shell. Width and height are the finished hole.
module power_boot(x_mid, shell_h, hole_w, hole_h) {
    opening(pi_ox + x_mid - hole_w / 2, -1,
            pcb_top + shell_h / 2 - hole_h / 2,
            hole_w, wall + 2, hole_h);
}

module port_openings() {
    // Cable boots, 0.1 mm larger than measured.
    power_boot((6.88 + 15.53) / 2, 3.2, 11 + boot_clear, 6.4 + boot_clear);
    power_boot((22.40 + 29.60) / 2, 3.0, 11.7 + boot_clear, 7.5 + boot_clear);
    power_boot((35.90 + 43.10) / 2, 3.0, 11.7 + boot_clear, 7.5 + boot_clear);
    // Audio barrel is 6 mm. The male boot needs a 9.5 mm opening.
    power_boot((51.00 + 57.00) / 2, 6.0, audio_boot, audio_boot);

    // Two stacked USB pairs and the ethernet jack.
    opening(case_x - wall - 1, pi_oy + 1.65 - port_gap, pcb_top - 0.8,
            wall + 2, 13.92 + 2 * port_gap, 16.0 + port_gap + 0.8);
    opening(case_x - wall - 1, pi_oy + 20.43 - port_gap, pcb_top - 0.8,
            wall + 2, 13.82 + 2 * port_gap, 16.0 + port_gap + 0.8);
    opening(case_x - wall - 1, pi_oy + 37.99 - port_gap, pcb_top - 0.8,
            wall + 2, 15.52 + 2 * port_gap, 13.5 + port_gap + 0.8);
}

// Board x and height above the PCB after a swing about the USB edge.
// deg is degrees. Positive lifts the SD side and shifts the shell toward USB.
function swing_x(x, z, deg) =
    pcb_x - (pcb_x - x) * cos(deg) + z * sin(deg);

function swing_z(x, z, deg) =
    (pcb_x - x) * sin(deg) + z * cos(deg);

// One station of a groove. open_top carries that station up through the rim.
module groove_box(x0, x1, z_h, deg, y0, sy, open_top) {
    xs = [for (x = [x0, x1], z = [0, z_h]) swing_x(x, z, deg)];
    zs = [for (x = [x0, x1], z = [0, z_h]) swing_z(x, z, deg)];
    xmin = min(xs) - groove_clear;
    xmax = max(xs) + groove_clear;
    z_lo = pcb_top + min(zs) - (deg < 1 ? 1 : 0);
    z_hi = pcb_top + (open_top ? max(max(zs), wall_z - pcb_top) + 0.4 : max(zs));
    translate([pi_ox + xmin, y0, z_lo])
        cube([xmax - xmin, sy, z_hi - z_lo]);
}

// Inner groove for one shell. Short hulls follow the arc. A single
// hull from the seat to the rim would cut inside the bow. The outside
// face stays closed.
module power_groove(x0, x1, z_h, depth) {
    step = 3;
    y0 = wall - depth;
    sy = depth + 0.2;
    for (deg = [0 : step : groove_swing - step])
        hull() {
            groove_box(x0, x1, z_h, deg, y0, sy, false);
            groove_box(x0, x1, z_h, deg + step, y0, sy, false);
        }
    groove_box(x0, x1, z_h, groove_swing, y0, sy, true);
}

module power_grooves() {
    // Shells past the board: USB-C 1.25, HDMI 1.43, audio barrel 2.50.
    // The inner wall is 0.8 mm outside the board. Depth clears that
    // and leaves an outer skin. Not a measured fit.
    power_groove(6.88, 15.53, 3.2, 1.2);  // USB-C
    power_groove(22.40, 29.60, 3.0, 1.2);  // micro HDMI 0
    power_groove(35.90, 43.10, 3.0, 1.2);  // micro HDMI 1
    power_groove(51.00, 57.00, 6.0, 2.4);  // audio barrel
}

// Flame slit. t = 0 is the lower point, t = 1 is the upper point.
// The belly sits low, like a flame, and both ends close to a point.
function flame_half(t, width) =
    let (
        a = 0.75,
        b = 1.45,
        tmax = a / (a + b),
        peak = pow(tmax, a) * pow(1 - tmax, b),
        u = min(max(t, 0), 1)
    )
    (u <= 0 || u >= 1) ? 0 :
        width / 2 * pow(u, a) * pow(1 - u, b) / peak;

function flame_pt(t, length, width, amp, side) =
    let (
        along = (t - 0.5) * length,
        wave = amp * sin(360 * t),
        half = flame_half(t, width)
    )
    [along, wave + side * half];

module flame_2d(length, width, amp) {
    steps = 36;
    polygon(concat(
        [for (i = [0 : steps]) flame_pt(i / steps, length, width, amp, 1)],
        [for (i = [steps - 1 : -1 : 1]) flame_pt(i / steps, length, width, amp, -1)]
    ));
}

// Prism centered on the origin. Length on X, wave on Y, through on Z.
module flame_prism(length, width, amp, depth) {
    linear_extrude(depth, center = true, convexity = 8)
        flame_2d(length, width, amp);
}

module intake_slots() {
    // Band on the power wall, between the audio boot and the lip.
    // The USB and ethernet openings reach the lip, so that wall has
    // no band left. One shared wave keeps the flames parallel.
    n = 8;
    pitch = 4.0;
    span = (n - 1) * pitch;
    slit_w = 2.4;
    amp = 0.5;
    depth = wall + 2;
    // Clear the audio boot, and stop short of the lip.
    audio_top = pcb_top + 3 + audio_boot / 2;
    slit_bot = ceil((audio_top + vent_gap) / layer_h) * layer_h;
    slit_top = wall_z - lip_h - 1.2;
    slit_l = slit_top - slit_bot;
    z = (slit_bot + slit_top) / 2;
    for (i = [0 : n - 1])
        translate([
            pi_ox + (pcb_x - span) / 2 + i * pitch,
            wall / 2,
            z
        ])
            multmatrix([
                [0, 1, 0, 0],
                [0, 0, 1, 0],
                [1, 0, 0, 0],
                [0, 0, 0, 1]
            ])
                flame_prism(slit_l, slit_w, amp, depth);
}

module side_slots() {
    // The SD flames start above the card slot. The GPIO flames use the
    // taller run, and their groups leave the finger scoop.
    pitch = 4.0;
    slit_top = wall_z - lip_h - 1.2;
    slit_w = 2.4;
    amp = 1.0;
    depth = wall + 2;
    sd_bot = ceil((pcb_bottom + 0.3 + vent_gap) / layer_h) * layer_h;
    sd_l = slit_top - sd_bot;
    sd_z = (sd_bot + slit_top) / 2;
    gpio_bot = 8;
    gpio_l = slit_top - gpio_bot;
    gpio_z = (gpio_bot + slit_top) / 2;

    sd_n = 12;
    sd_span = (sd_n - 1) * pitch;
    for (i = [0 : sd_n - 1])
        translate([wall / 2, (case_y - sd_span) / 2 + i * pitch, sd_z])
            multmatrix([
                [0, 0, 1, 0],
                [0, 1, 0, 0],
                [1, 0, 0, 0],
                [0, 0, 0, 1]
            ])
                flame_prism(sd_l, slit_w, amp, depth);

    gpio_n = 7;
    for (i = [0 : gpio_n - 1]) {
        x = 10 + i * pitch;
        for (px = [x, case_x - x])
            translate([px, case_y - wall / 2, gpio_z])
                multmatrix([
                    [0, 1, 0, 0],
                    [0, 0, 1, 0],
                    [1, 0, 0, 0],
                    [0, 0, 0, 1]
                ])
                    flame_prism(gpio_l, slit_w, amp, depth);
    }
}

module sd_card_slot() {
    // The card goes in after the board. The top stays at the reader
    // mouth. The cut runs through the bottom of the wall and 4 mm
    // into the floor, so the card can come up into the reader.
    y0 = 22.11;
    sy = 11.99;
    slot_top = pcb_bottom + 0.3;
    into_floor = 4;
    translate([-0.2, pi_oy + y0 - line_w, -0.2])
        cube([wall + into_floor + 0.2, sy + 2 * line_w, slot_top + 0.2]);
}

module sd_lip_pocket() {
    // The microSD housing sticks 2.27 mm past the board edge, which is
    // 1.47 mm into this wall. The pocket stops 1.2 mm short of the outside.
    lip_y = 22.51;
    lip_h = 33.51 - 22.51;
    pocket = wall - 3 * line_w;
    translate([wall - pocket, pi_oy + lip_y - line_w, floor_z])
        cube([pocket + 0.2, lip_h + 2 * line_w, riser_h]);
}

module snap_bicone() {
    cylinder(r1 = 0, r2 = snap_r, h = snap_h, $fn = 48);
    translate([0, 0, snap_h])
        cylinder(r1 = snap_r, r2 = 0, h = snap_h, $fn = 48);
}

// One on the SD wall, one on the USB wall. Axis is vertical.
module snap_pair(z0) {
    x0 = wall - snap_bite + snap_r;
    for (x = [x0, case_x - x0])
        translate([x, case_y / 2, z0])
            snap_bicone();
}

module finger_scoop() {
    // GPIO wall. The lid edge stays whole, so a finger can lift it.
    // Leaves two lines of the inner wall for the lip to register on.
    scoop_w = 16;
    scoop_d = wall - 2 * line_w;
    scoop_h = 8;
    translate([(case_x - scoop_w) / 2, case_y - scoop_d, wall_z - scoop_h])
        cube([scoop_w, scoop_d + 1, scoop_h + 0.2]);
}

module base() {
    difference() {
        rounded_box(case_x, case_y, wall_z, case_r);
        translate([wall, wall, floor_z])
            rounded_box(case_x - 2 * wall, case_y - 2 * wall, wall_z, case_r / 2);
        screw_holes();
        port_openings();
        power_grooves();
        intake_slots();
        side_slots();
        sd_lip_pocket();
        sd_card_slot();
        finger_scoop();
        snap_pair(wall_z - lip_h);
    }
}

module fan_slots() {
    // Same flame as the wall vents, lying along X. One shared wave.
    n = 6;
    pitch = 4.0;
    span = (n - 1) * pitch;
    slit_l = 26;
    slit_w = 2.4;
    amp = 1.0;
    for (i = [0 : n - 1])
        translate([
            pi_ox + fan_cx,
            pi_oy + fan_cy - span / 2 + i * pitch,
            lid_z / 2
        ])
            flame_prism(slit_l, slit_w, amp, lid_z + 0.4);
}

module lid_print() {
    // Plate on the bed. Lip prints upward, so the lid needs no supports.
    // The lip follows the inner wall, 0.4 mm clear of it.
    ox = wall + lip_gap;
    oy = wall + lip_gap;
    sx = case_x - 2 * ox;
    sy = case_y - 2 * oy;
    r_out = case_r / 2 - lip_gap;
    difference() {
        union() {
            rounded_box(case_x, case_y, lid_z, case_r);
            snap_pair(lid_z);
            translate([ox, oy, lid_z])
                difference() {
                    rounded_box(sx, sy, lip_h, r_out);
                    translate([lip_t, lip_t, -0.1])
                        rounded_box(sx - 2 * lip_t, sy - 2 * lip_t, lip_h + 0.2, line_w);
                }
        }
        fan_slots();
    }
}

module lid_on_case() {
    translate([0, 0, wall_z + lid_z])
        mirror([0, 0, 1])
            lid_print();
}

module assembled() {
    base();
    lid_on_case();
    reference_parts();
}

module printable() {
    base();
    translate([case_x + sample_gap, 0, 0])
        lid_print();
}

echo(str("case ", case_x, " x ", case_y, " x ", wall_z,
         " mm, interior with lid ", wall_z - floor_z,
         " mm, closed outside ", wall_z + lid_z,
         " mm, fan top ", fan_top, " mm"));

if ($preview)
    assembled();

translate([sample_x + sample_gap, 0, 0])
    printable();
