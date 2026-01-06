////////////////////////////////////////////////////////////
// UNIVERSAL SINGLE-USE JUICE CONCENTRATE CAP
// Units: mm | Shrinkage: 1.5% | PP Food Grade
////////////////////////////////////////////////////////////

$fn = 240;

// ================= GLOBAL =================
shrink = 1.015;

// ---------------- BASE BODY ----------------
cap_od = 33.0 * shrink;
cap_height = 23.0 * shrink;
wall = 0.8 * shrink;

// ---------------- THREAD ----------------
thread_od = 28.0 * shrink;
thread_pitch = 3.18 * shrink;
thread_height = 2.4 * shrink;
thread_length = 9.5 * shrink;
thread_start = 2.0 * shrink;
thread_starts = 3;

// ---------------- CHAMBER ----------------
chamber_d = 20.0 * shrink;
chamber_depth = 9.0 * shrink;

// ---------------- SPIKE ----------------
spike_base_d = 2.8 * shrink;
spike_height = 3.8 * shrink;
spike_tip_angle = 28;
spike_tip_radius = 0.2 * shrink;
spike_fillet = 0.6 * shrink;

// ---------------- FLOW RIBS ----------------
rib_thk = 0.6 * shrink;
rib_h = 2.0 * shrink;
rib_twist = 15;

// ---------------- GASKET GROOVE ----------------
groove_id = 26.5 * shrink;
groove_width = 1.8 * shrink;
groove_depth = 1.2 * shrink;
groove_z = 2.5 * shrink;

// ---------------- TAMPER RING ----------------
ring_h = 3.0 * shrink;
ring_wall = 0.9 * shrink;
bridge_w = 0.35 * shrink;
bridge_t = 0.6 * shrink;
bridges = 8;

// =======================================================
// MODULES
// =======================================================

// ---------------- CAP BODY ----------------
module cap_body() {
    difference() {
        cylinder(h=cap_height, d=cap_od);
        translate([0,0,wall])
            cylinder(h=cap_height, d=cap_od - 2*wall);
    }
}

// ---------------- THREAD ----------------
module helical_thread() {
    for (i=[0:thread_starts-1]) {
        rotate([0,0,360/thread_starts*i])
            translate([0,0,thread_start])
                linear_extrude(
                    height=thread_length,
                    twist=360*thread_length/thread_pitch
                )
                translate([thread_od/2 - thread_height,0])
                    square([thread_height, thread_pitch/2]);
    }
}

// ---------------- CHAMBER CUT ----------------
module chamber_cut() {
    translate([0,0,cap_height - chamber_depth])
        cylinder(h=chamber_depth + 1, d=chamber_d);
}

// ---------------- PIERCING SPIKE ----------------
module piercing_spike() {

    cone_h = spike_height - spike_tip_radius;
    cone_top_d = 2 * tan(spike_tip_angle/2) * cone_h;

    translate([0,0,cap_height - chamber_depth])
    union() {

        // Base fillet (approximated)
        hull() {
            cylinder(h=0.01, d=spike_base_d + 2*spike_fillet);
            translate([0,0,spike_fillet])
                cylinder(h=0.01, d=spike_base_d);
        }

        // Main cone
        translate([0,0,spike_fillet])
            cylinder(
                h=cone_h,
                d1=spike_base_d,
                d2=cone_top_d
            );

        // Rounded tip
        translate([0,0,cone_h + spike_fillet])
            sphere(r=spike_tip_radius);
    }
}

// ---------------- FLOW RIB ----------------
module flow_rib() {
    linear_extrude(
        height=rib_h,
        twist=rib_twist
    )
    translate([2,0])
        square([rib_thk,1]);
}

// ---------------- GASKET GROOVE ----------------
module gasket_groove() {
    translate([0,0,groove_z])
        difference() {
            cylinder(h=groove_width, d=groove_id + 2*groove_depth);
            cylinder(h=groove_width, d=groove_id);
        }
}

// ---------------- TAMPER RING ----------------
module tamper_ring() {
    translate([0,0,-ring_h])
        difference() {
            cylinder(h=ring_h, d=cap_od + 2*ring_wall);
            cylinder(h=ring_h, d=cap_od);
        }

    for(i=[0:bridges-1]) {
        rotate([0,0,360/bridges*i])
            translate([cap_od/2, -bridge_w/2, -ring_h])
                cube([bridge_w, bridge_t, ring_h]);
    }
}

// =======================================================
// ASSEMBLY
// =======================================================

difference() {
    union() {
        cap_body();
        helical_thread();
        tamper_ring();

        // Flow ribs
        for(i=[0:2])
            rotate([0,0,i*120])
                translate([0,0,cap_height - chamber_depth - rib_h])
                    flow_rib();

        piercing_spike();
    }

    chamber_cut();
    gasket_groove();
}
