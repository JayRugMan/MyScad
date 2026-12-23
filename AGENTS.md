# MyScad

OpenSCAD models, millimeters. Edit the `.scad` already open. OpenSCAD reloads on save.

Compile with `/home/jason/appImages/openscad-man` and `--backend=Manifold`. The printer is a Bambu Lab P1S, 256 mm bed, 0.4 mm nozzle, 0.20 mm layers, 0.40 mm lines. Keep solid features on a full line and a full layer. No supports, and do not scale in the slicer.

Ask which filament a new job uses. Do not invent temperatures. Do not write or commit an STL in this repo. Jason saves those himself. To check the bed, export an ASCII STL under `/tmp` (`--export-format=asciistl --hardwarnings --summary=all`), require each axis of `geometry.bounding_box.size` within 256 mm, then delete the file. Do not write a 3MF, run Bambu Studio, or upload.

Preview (`$preview`) may show fit samples. Render and STL export are the printable parts only.

## NaCl cell

`NaClCell.scad` is the diluted Great Salt Lake brine cell in PETG. Four 100×100×0.5 mm magnesium sheets are one anode. Four matching copper sheets are one cathode. Order from the −Y wall: Mg, Cu, Mg, Cu, Mg, Cu, Mg, Cu. Faces are 4 mm apart, with three 3.2 mm posts in each gap. Sheets sit on ledges 8 mm off the floor so brine moves under them, and stay 8 mm under the fill line. Slots are cut into the short-end walls, with no gap between the wall and the slots. Magnesium slots are deeper on −X and copper slots are deeper on +X, by 6 mm. That stagger was set for a 5.1 mm wide jaw and does not describe the clips in hand. Those are Home Depot clips, about 33 mm long, with about 10.5 mm on the sheet. Their width across the gap has not been measured. The clip stands vertical. The slot bank stops 12 mm below the sheet top, which still clears that bite. The other 22.5 mm stands above the sheet. The wall above the fill line is 16 mm, so the lid underside is 21.6 mm above the sheet and does not clear the handle. Leads are insulated stranded copper already on hand or from a local shelf. This is a proof of concept, so do not require wire ordered online. The sheets face each other for 94 mm of their width. The short ends are 13.2 mm, with 4 mm of plastic behind the deepest slot. The wires are separate from the plastic. Tie the four magnesium sheets to one lead and the four copper sheets to the other. Cells add voltage by wiring this cell's copper lead to the next cell's magnesium lead. The lid studs are closed on top. Hydrogen leaves through the side slits, and the leads leave through the wider slits. Leave those slits open. Do not seal the cell and do not charge it. The open gap above the slot banks is already cut away. The 13.2 mm end banks are the heavy plastic. Do not thin that 6 mm stagger until the Home Depot clip's width across the gap is measured.

Both dovetail tails are on the −Y face. Both sockets are on the +Y face. The next cell is identical and drops straight down. Only the socket wall is thick: tail wall and short ends 4.0 mm, socket wall 8.4 mm, floor 4.2 mm, lid 2.4 mm. The joint starts at half the rim height, stops at the lid ledge, and climbs at 60° from the bed so a slicer set to a 45° overhang threshold does not support it. The socket stays open through the rim. The body is 114 × 52.4 × 136.2 mm. The tails add 4 mm on −Y. Brine to the fill line is about 363 mL. Plates and brine are preview only.

The header comment in the file is the print note. Read it before changing dimensions.

The lid is a 2.4 mm plate. Four vent studs, 9.6 mm across and 8 mm tall, each have a 2.4 mm slit in the outer face. Two lead studs, 11.2 mm across and 12 mm tall, sit at x = ±46 mm and each have a 6.4 mm slit facing out the short end. Leave the tub, the joint, and the plate stack as they are until asked. Do not write a docs article for this cell.
