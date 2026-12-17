# 1U 10-inch rack tray

For a Raspberry Pi 3B or 3B+, and a Pi Zero side by side, in one 10-inch rack unit.

Two hole patterns, same tray layout:

- **Standard 10"** (`pi3-2xzero-10in-rack-mount.stl`) — DeskPi RackMate, Delock, MikroTik, and racks with the same spacing. Panel 254 mm wide, two mid-height rack holes 236.525 mm centre to centre, M5 or 10-32.
- **Lab Rax** (`pi3-zero-lab-rax-mount.stl`) — built on the Lab Rax 1U blank plate: 253.0 x 44.5 mm face, 2.5 thick, r=5 corners, four M6 holes (6.6 mm) two per side. Hole centres 8.0 mm in from the left/right plate edges (237.0 mm apart) and 15.75 mm either side of the plate centre (31.5 mm apart). The base tray grows behind the plate.

Port windows in the Lab Rax plate match the Pi 3B/3B+ viewed from the front: LAN on the left, the four USBs to the right (the Pi 4 layout mirrored). The Zero window covers its microUSB and miniHDMI.

Print either STL with the floor on the bed and no supports. PETG or PLA, 0.2 mm layers, 3 perimeters, 20% infill. Six M2.5 self-tapping screws (6 mm) hold the boards; four rack screws hold the panel.

Sources: `pi3-2xzero-10in-rack-mount.scad` and `pi3-zero-lab-rax-mount.scad`. `lab-rax-plate.stl` is the blank plate mesh in print orientation, kept for reference.
