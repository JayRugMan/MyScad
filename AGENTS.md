# MyScad

OpenSCAD models, millimeters. Edit the `.scad` already open. OpenSCAD reloads on save.

Compile with `/home/jason/appImages/openscad-man` and `--backend=Manifold`. The printer is a Bambu Lab P1S, 256 mm bed, 0.4 mm nozzle, 0.20 mm layers, 0.40 mm lines. Keep solid features on a full line and a full layer. No supports, and do not scale in the slicer.

Ask which filament a new job uses. Do not invent temperatures. When asked for an STL, write one ASCII STL beside the `.scad` (`--export-format=asciistl --hardwarnings --summary=all`). Each axis of `geometry.bounding_box.size` must be within 256 mm. Do not write a 3MF, run Bambu Studio, or upload.

Preview (`$preview`) may show fit samples. Render and STL export are the printable parts only.

## NaCl cell

`NaClCell.scad` is the diluted Great Salt Lake brine cell in PETG. Four 100×100×0.5 mm magnesium sheets are one anode. Four matching copper sheets are one cathode. Order from the −Y wall: Mg, Cu, Mg, Cu, Mg, Cu, Mg, Cu. Faces are 4 mm apart, with three 3.2 mm posts in each gap. Sheets sit on ledges 8 mm off the floor so brine moves under them, and stay 8 mm under the fill line. The wires are separate from the plastic. Tie the four magnesium sheets to one lead and the four copper sheets to the other. Cells add voltage by wiring this cell's copper lead to the next cell's magnesium lead. Leave the vents open. Do not seal the cell and do not charge it.

Both dovetail tails are on the −Y face. Both sockets are on the +Y face. The next cell is identical and drops straight down. Only the socket wall is thick: tail wall and short ends 4.0 mm, socket wall 8.4 mm, floor 4.2 mm, lid 2.4 mm. The joint starts at half the rim height, stops at the lid ledge, and climbs at 45° so it needs no supports. The socket stays open through the rim. The body is 114 × 52.4 × 132.2 mm. The tails add 4 mm on −Y. Brine to the fill line is about 392 mL. Plates and brine are preview only.

The header comment in the file is the print note. Read it before changing dimensions.

Next change is stylizing the lid. Leave the tub, the joint, and the plate stack as they are until asked. Do not write a docs article for this cell.
