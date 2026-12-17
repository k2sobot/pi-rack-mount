// ============================================================
//  1U Lab Rax tray for a Raspberry Pi 3B/3B+ and a Pi Zero
//
//  Front panel = the Lab Rax 1U blank plate, rebuilt to the
//  plate's own measurements (read off the 3MF):
//    253.0 x 44.5 mm face, 2.5 thick, r=5 corners,
//    four M6 holes (6.6 mm dia), 2 per side:
//    8.0 mm in from left/right edges (237.0 mm apart),
//    15.75 mm each side of the panel centre (31.5 apart).
//
//  Port windows (3B+ layout, viewed from the front):
//    LAN left, 4x USB right -- the Pi 4 shell mirrored.
//
//  Print: PETG or PLA, floor on the bed, NO supports.
//         0.2mm layers, 3 perimeters, 20% infill.
//  Fasteners: 6x M2.5 self-tapping screws (6mm), 4x M6.
// ============================================================

$fn = 64;

// ---------- plate (Lab Rax 1U blank) ----------
plate_w = 253.0;
plate_h = 44.5;
plate_t = 2.5;
corner_r = 5.0;
rack_hole_d = 6.6;
hole_in_x  = 8.0;    // from left/right plate edge
hole_pair  = 31.5;   // vertical spacing of the pair

// ---------- tray ----------
// The plate hangs out past the body like the Pi 4 sample:
// body narrower than the panel, ears sit over the rails.
// Sample proportions: the body hugs the boards (walls 3mm out,
// ~3mm clearance) and the plate stands well past it.
body_w  = 111;      // tray body width (plate is 253, ears ~71 a side)
body_x0 = (plate_w - body_w)/2;
depth   = 110;
floor_t = 2.5;
wall_t  = 3;
wall_h  = 20;
rear_lip_h = 8;

// ---------- board mounts ----------
standoff_h = 5;
boss_d     = 7;
pilot_d    = 2.2;   // M2.5 self-tapping pilot
inset      = 3.5;   // board hole inset from board edge

// Pi 3B/B+: 85.6 x 56.5 mm; LAN corner at low x (LAN on the
// left viewed from the front), power corner likewise low x.
pi3_wd = 56.5;  pi3_dp = 85.6;
pi3_x  = 77;    pi3_y  = 16;

// Pi Zero: 65 x 30 mm, microUSB + miniHDMI on one 30 edge
pz_wd = 30;  pz_dp = 65;
pz_x  = 146; pz_y  = 15;

module box(x0,x1, y0,y1, z0,z1) translate([x0,y0,z0]) cube([x1-x0, y1-y0, z1-z0]);

// the blank plate, standing: front face at y=0, bottom at z=0
module plate(){
    difference(){
        translate([corner_r, 0, corner_r])
          hull() for(sx=[0, plate_w-2*corner_r], sz=[0, plate_h-2*corner_r])
            translate([sx, 0, sz]) rotate([-90,0,0]) cylinder(r=corner_r, h=plate_t);
        for(hx=[hole_in_x, plate_w-hole_in_x],
            hz=[plate_h/2-hole_pair/2, plate_h/2+hole_pair/2])
            translate([hx, -1, hz]) rotate([-90,0,0])
                cylinder(d=rack_hole_d, h=plate_t+2);
    }
}

module standoff(x,y){
    translate([x,y,floor_t]) cylinder(d=boss_d, h=standoff_h-1.0);
    translate([x,y,floor_t+standoff_h-1.0]) cylinder(d1=boss_d, d2=2.6, h=1.0);
}

module board_standoffs(bx, by, bwx, bdy){
    for(sx=[bx+inset, bx+bwx-inset], sy=[by+inset, by+bdy-inset])
        standoff(sx, sy);
}

module board_pilots(bx, by, bwx, bdy){
    for(sx=[bx+inset, bx+bwx-inset], sy=[by+inset, by+bdy-inset])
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
            plate();                                        // blank plate face
            box(body_x0, body_x0+body_w, 1.0, depth, 0, floor_t);        // floor, bonded into the plate
            box(body_x0, body_x0+wall_t, 1.0, depth, 0, wall_h);          // left wall
            box(body_x0+body_w-wall_t, body_x0+body_w, 1.0, depth, 0, wall_h); // right wall
            box(body_x0, body_x0+body_w, depth-3, depth, 0, rear_lip_h);  // rear lip
            board_standoffs(pi3_x, pi3_y, pi3_wd, pi3_dp);
            board_standoffs(pz_x,  pz_y,  pz_wd,  pz_dp);
        }
        // M2.5 pilot holes in the standoffs
        board_pilots(pi3_x, pi3_y, pi3_wd, pi3_dp);
        board_pilots(pz_x,  pz_y,  pz_wd,  pz_dp);
        // Pi 3 port windows: LAN left, USBs right (front view)
        box(pi3_x,     pi3_x+18,     -plate_t-1, plate_t+1, 3.5, 24); // LAN (RJ45)
        box(pi3_x+18,  pi3_x+pi3_wd, -plate_t-1, plate_t+1, 3.5, 24); // 4x USB
        // Pi Zero window (microUSB + miniHDMI)
        box(pz_x+6, pz_x+pz_wd-6, -plate_t-1, plate_t+1, 3.5, 15);
        // SD access window under the Pi 3 (slot on board underside)
        box(pi3_x+2, pi3_x+pi3_wd-2, pi3_y+40, pi3_y+pi3_dp-4, -1, floor_t+1);
        // access window under the Zero
        box(pz_x+6, pz_x+pz_wd-6, pz_y+8, pz_y+pz_dp-6, -1, floor_t+1);
        // cable-tie slots in the gap between the boards
        slot(139.5, 25, 4, 12);
        slot(139.5, 70, 4, 12);
    }
}

mount();
