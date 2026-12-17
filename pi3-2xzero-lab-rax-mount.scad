// ============================================================
//  1U Lab Rax tray
//  Raspberry Pi 3B/B+  +  2x Raspberry Pi Zero (or Zero W/WH)
//
//  Same tray as pi3-2xzero-10in-rack-mount.scad, but with the
//  Lab Rax side-hole pattern (read off the Lab Rax 1U blank
//  plate, model by S_C_H_1_Z_0):
//    - panel: 253.0 x 44.45 mm (1U)
//    - 4x M6 holes (6.6 mm dia), 2 near each side
//    - hole centres 8.0 mm in from the left/right panel edges
//      (237.0 mm horizontal spacing)
//    - hole centres 6.475 mm in from the top/bottom panel edges
//      (31.5 mm vertical spacing, centred in the U)
//
//  Print: PETG or PLA, floor on the bed, NO supports.
//         0.2mm layers, 3 perimeters, 20% infill.
//  Fasteners: 8x M2.5 self-tapping screws (6mm)
//             4x M6 rack screws
// ============================================================

$fn = 64;

// ---------- rack (Lab Rax) ----------
panel_w     = 253;      // Lab Rax 1U panel width
u_h         = 44.45;    // 1U height
hole_in_x   = 8.0;      // hole centre inset from left/right panel edge
hole_dz     = 31.5;     // vertical spacing of the hole pair
rack_hole_d = 6.6;      // M6 clearance
panel_t     = 4;

// ---------- tray ----------
depth   = 110;
floor_t = 2.5;
wall_t  = 3;
wall_h  = 20;

// ---------- board mounts ----------
standoff_h = 5;
boss_d     = 7;
pilot_d    = 2.2;   // M2.5 self-tapping pilot
inset      = 3.5;   // board hole inset from board edge

// Pi 3B/B+: 85.6 x 56.5 mm, USB/LAN cluster on one 56.5 edge
pi3_l = 85.6;  pi3_w = 56.5;
pi3_x = 22;    pi3_y = 8;     // board left edge / front edge (recess)

// Pi Zero: 65 x 30 mm, microUSB + miniHDMI on one 30 edge
pz_l = 65;  pz_w = 30;
pz1_x = 95; pz2_x = 132;  pz_y = 8;

hole_z = [ (u_h-hole_dz)/2, (u_h+hole_dz)/2 ];   // 6.475 / 37.975

module box(x0,x1, y0,y1, z0,z1) translate([x0,y0,z0]) cube([x1-x0, y1-y0, z1-z0]);

// solid flat-top boss; pilot hole is subtracted in mount()
module standoff(x,y){
    translate([x,y,floor_t]) cylinder(d=boss_d, h=standoff_h);
}

module board_standoffs(bx, by, bl, bw){
    for(sx=[bx+inset, bx+bw-inset], sy=[by+inset, by+bl-inset])
        standoff(sx, sy);
}

module board_pilots(bx, by, bl, bw){
    for(sx=[bx+inset, bx+bw-inset], sy=[by+inset, by+bl-inset])
        // pilot opens at the boss top, blind 1mm above the bed side
        translate([sx, sy, 1.0]) cylinder(d=pilot_d, h=standoff_h+floor_t+0.6);
}

module slot(cx, cy, w, l){
    hull(){
        translate([cx, cy-l/2+w/2, -1]) cylinder(d=w, h=floor_t+2);
        translate([cx, cy+l/2-w/2, -1]) cylinder(d=w, h=floor_t+2);
    }
}

module mount(){
    difference(){
        union(){
            box(0,panel_w, -panel_t, 0, 0, u_h);                 // front panel
            box(0,panel_w, 0, depth, 0, floor_t);                // floor
            box(0,wall_t, 0, depth, 0, wall_h);                  // left wall
            box(panel_w-wall_t,panel_w, 0, depth, 0, wall_h);   // right wall
            box(0,panel_w, depth-wall_t, depth, 0, 8);           // rear lip
            board_standoffs(pi3_x, pi3_y, pi3_l, pi3_w);
            board_standoffs(pz1_x, pz_y, pz_l, pz_w);
            board_standoffs(pz2_x, pz_y, pz_l, pz_w);
        }
        // M2.5 pilot holes in the standoffs
        board_pilots(pi3_x, pi3_y, pi3_l, pi3_w);
        board_pilots(pz1_x, pz_y, pz_l, pz_w);
        board_pilots(pz2_x, pz_y, pz_l, pz_w);
        // Lab Rax mounting holes: 2 per side, M6
        for(hx=[hole_in_x, panel_w-hole_in_x], hz=hole_z)
            translate([hx, -panel_t-1, hz]) rotate([-90,0,0])
                cylinder(d=rack_hole_d, h=panel_t+2);
        // Pi 3 port cutout (4x USB + Ethernet)
        box(pi3_x, pi3_x+pi3_w, -panel_t-1, 0.01, 4, 29);
        // Pi Zero port cutouts (2x microUSB + miniHDMI each)
        for(zx=[pz1_x+pz_w/2, pz2_x+pz_w/2])
            box(zx-13, zx+13, -panel_t-1, 0.01, 4, 15);
        // panel vents
        for(vx=[40:25:215])
            translate([vx, -panel_t-1, 35]) rotate([-90,0,0])
                cylinder(d=5, h=panel_t+2);
        // SD access window under Pi 3 (slot is on the board underside)
        box(32, 68, 76, 96, -1, floor_t+1);
        // access windows under the Zeros
        for(zx=[pz1_x+pz_w/2, pz2_x+pz_w/2])
            box(zx-8, zx+8, pz_y+7, pz_y+56, -1, floor_t+1);
        // cable-tie slots, spare right area
        slot(190, 30, 4, 12);
        slot(190, 75, 4, 12);
        slot(224, 30, 4, 12);
        slot(224, 75, 4, 12);
    }
}

mount();

echo(str("Lab Rax hole centres, x: ", hole_in_x, " and ", panel_w-hole_in_x,
         " mm from panel left; z: ", hole_z[0], " and ", hole_z[1],
         " mm from panel bottom; spacing ", panel_w-2*hole_in_x, " x ", hole_dz));
