/* [Enclosure Dimensions] */
// Overall width (X) in mm
enclosure_width = 260;      // [150:1:400]
// Overall depth (Y) in mm
enclosure_depth = 235;      // [150:1:350]
// Overall height (Z) in mm
enclosure_height = 45;      // [25:1:100]
// Shell wall thickness in mm
wall_thickness = 3;         // [1.5:0.5:8]
// Vertical edge corner radius in mm
corner_radius = 4;          // [1:0.5:15]
// Split seam height between bottom and top shell in mm
split_height = 33;          // [15:1:40]

/* [Screen Cutout] */
// Screen cutout width in mm
screen_width = 166;         // [50:1:240]
// Screen cutout depth (Y) in mm
screen_depth = 101;         // [40:1:180]
// Distance from top (rear) edge to screen cutout in mm
screen_top_margin = 15;     // [5:1:50]

/* [Keyboard Pocket] */
// Keyboard pocket width in mm
keyboard_width = 242;       // [100:1:250]
// Keyboard pocket depth (Y) in mm
keyboard_depth = 92;        // [40:1:150]
// Keyboard pocket recess depth (Z) in mm
keyboard_pocket_height = 8; // [2:0.5:20]
// Gap below screen cutout in mm
keyboard_top_gap = 12;      // [4:1:40]

/* [Internal PCB Standoffs (Left Side)] */
// M2.5 standoff outer diameter in mm
standoff_outer_dia = 5;     // [3:0.5:10]
// M2.5 standoff inner hole diameter in mm
standoff_hole_dia = 2.5;    // [1.5:0.1:5]
// Standoff height above inside floor in mm
standoff_height = 6;        // [2:0.5:20]
// Horizontal mounting hole spacing in mm
standoff_spacing_x = 58;    // [20:1:100]
// Vertical mounting hole spacing in mm
standoff_spacing_y = 49;    // [20:1:100]
// Pattern center X offset on left side in mm
standoff_center_x = -50;    // [-100:1:-20]
// Pattern center Y offset in mm
standoff_center_y = 52;     // [-60:1:80]

/* [Battery Compartment (Right Side)] */
// Battery compartment width (X) in mm
battery_width = 72;         // [30:1:110]
// Battery compartment length (Y) in mm
battery_length = 152;       // [50:1:200]
// Battery compartment wall height in mm
battery_height = 28;        // [10:1:36]
// Battery compartment partition wall thickness in mm
battery_wall = 3;           // [1.5:0.5:6]
// Battery compartment Y center offset in mm
battery_center_y = 0;       // [-40:1:40]

/* [Rear USB Port Cutout] */
// USB port cutout width in mm
usb_cutout_width = 55;      // [10:1:120]
// USB port cutout height in mm
usb_cutout_height = 12;     // [5:1:30]
// USB port cutout center Z height in mm
usb_cutout_z = 22.5;        // [10:0.5:35]
// USB port cutout horizontal offset in mm
usb_cutout_x = -50;         // [-80:1:80]

/* [Assembly & Colors] */
// Vertical explode offset for top shell and retainer clip in mm
explode_top = 0;            // [0:5:100]
top_shell_color = "#CFD8DC";
pocket_color = "#607D8B";
bottom_shell_color = "#455A64";
interior_color = "DarkOrange";
custom_part_color = "#2E7D32";

$fn = 48;

eps = 0.02;

// Derived Y positions (origin centered in X and Y, Z=0 at bottom)
top_edge_y = enclosure_depth / 2;
screen_center_y = top_edge_y - screen_top_margin - screen_depth / 2;
keyboard_center_y = top_edge_y - screen_top_margin - screen_depth - keyboard_top_gap - keyboard_depth / 2;

module rounded_rect_2d(w, d, r) {
    offset(r = r)
        square([w - 2 * r, d - 2 * r], center = true);
}

module bottom_shell() {
    inner_w = enclosure_width - 2 * wall_thickness;
    inner_d = enclosure_depth - 2 * wall_thickness;
    inner_r = max(0.5, corner_radius - wall_thickness);

    difference() {
        linear_extrude(height = split_height)
            rounded_rect_2d(enclosure_width, enclosure_depth, corner_radius);

        // Open hollow interior above 3 mm floor
        translate([0, 0, wall_thickness])
            linear_extrude(height = split_height - wall_thickness + 1)
                rounded_rect_2d(inner_w, inner_d, inner_r);

        // Rear wall rectangular USB port cutout (55 x 12 mm at +Y wall, aligned with Pi standoffs)
        translate([usb_cutout_x, enclosure_depth / 2 - wall_thickness / 2, usb_cutout_z])
            cube([usb_cutout_width, wall_thickness + 2, usb_cutout_height], center = true);

        // Rear cooling vent slots above Raspberry Pi SoC area
        for (i = [-2 : 2]) {
            translate([standoff_center_x + i * 9, enclosure_depth / 2 - wall_thickness / 2, split_height - 4])
                cube([3, wall_thickness + 2, 5], center = true);
        }
    }
}

module top_shell() {
    inner_w = enclosure_width - 2 * wall_thickness;
    inner_d = enclosure_depth - 2 * wall_thickness;
    inner_r = max(0.5, corner_radius - wall_thickness);
    top_h = enclosure_height - split_height;

    difference() {
        translate([0, 0, split_height])
            linear_extrude(height = top_h)
                rounded_rect_2d(enclosure_width, enclosure_depth, corner_radius);

        // Hollow interior under 3 mm top wall
        translate([0, 0, split_height - 1])
            linear_extrude(height = top_h - wall_thickness + 1)
                rounded_rect_2d(inner_w, inner_d, inner_r);

        // Rectangular screen cutout through top face (166 x 101 mm)
        translate([0, screen_center_y, enclosure_height - wall_thickness - 1])
            linear_extrude(height = wall_thickness + 2)
                square([screen_width, screen_depth], center = true);

        // Rectangular opening for the keyboard pocket (242 x 92 mm)
        translate([0, keyboard_center_y, enclosure_height - wall_thickness - 1])
            linear_extrude(height = wall_thickness + 2)
                square([keyboard_width, keyboard_depth], center = true);
    }
}

module keyboard_pocket_tray() {
    // 8 mm deep recessed pocket tray (242 x 92 x 8 mm inner recess) with 3 mm walls and floor
    tray_bottom_z = enclosure_height - keyboard_pocket_height - wall_thickness;
    outer_w = keyboard_width + 2 * wall_thickness;
    outer_d = keyboard_depth + 2 * wall_thickness;

    translate([0, keyboard_center_y, tray_bottom_z]) {
        difference() {
            // Tray walls and floor from Z = 34 up to top face
            linear_extrude(height = keyboard_pocket_height + wall_thickness - eps)
                square([outer_w, outer_d], center = true);

            // Cut 242 x 92 x 8 mm pocket recess from Z = 37 up to Z = 45
            translate([0, 0, wall_thickness])
                linear_extrude(height = keyboard_pocket_height + 1)
                    square([keyboard_width, keyboard_depth], center = true);

            // Keep top bezel face flush where top_shell sits (Z = 42..45 outside the 242x92 opening)
            translate([0, 0, keyboard_pocket_height])
                difference() {
                    linear_extrude(height = wall_thickness + 1)
                        square([outer_w + 2, outer_d + 2], center = true);
                    translate([0, 0, -0.5])
                        linear_extrude(height = wall_thickness + 2)
                            square([keyboard_width, keyboard_depth], center = true);
                }
        }
    }
}

module pcb_standoffs() {
    offsets = [
        [-standoff_spacing_x / 2, -standoff_spacing_y / 2],
        [ standoff_spacing_x / 2, -standoff_spacing_y / 2],
        [-standoff_spacing_x / 2,  standoff_spacing_y / 2],
        [ standoff_spacing_x / 2,  standoff_spacing_y / 2]
    ];

    for (pos = offsets) {
        translate([standoff_center_x + pos[0], standoff_center_y + pos[1], wall_thickness - eps]) {
            difference() {
                cylinder(h = standoff_height + eps, d = standoff_outer_dia);
                translate([0, 0, eps])
                    cylinder(h = standoff_height + 2 * eps, d = standoff_hole_dia);
            }
        }
    }
}

module battery_compartment() {
    // 152 x 72 x 28 mm internal compartment flush against inner right wall (+X)
    inner_right_x = enclosure_width / 2 - wall_thickness;
    bay_center_x = inner_right_x - battery_width / 2;
    outer_w = battery_width + battery_wall;
    outer_l = battery_length + 2 * battery_wall;

    translate([bay_center_x - battery_wall / 2, battery_center_y, wall_thickness - eps]) {
        difference() {
            translate([0, 0, (battery_height + eps) / 2])
                cube([outer_w, outer_l, battery_height + eps], center = true);

            translate([battery_wall / 2 + eps, 0, (battery_height + 2 * eps) / 2 + eps])
                cube([battery_width + 2 * eps, battery_length, battery_height + 2 * eps], center = true);
        }
    }
}

// Custom part ("modeled by me"): battery retainer clip (30 x 15 x 3 mm, dual 3.2 mm M3 holes)
module battery_retainer_clip() {
    difference() {
        cube([30, 15, 3], center = true);
        translate([-9, 0, 0])
            cylinder(h = 4, d = 3.2, center = true);
        translate([9, 0, 0])
            cylinder(h = 4, d = 3.2, center = true);
    }
}

// Bottom enclosure assembly
color(bottom_shell_color)
    bottom_shell();

color(interior_color) {
    pcb_standoffs();
    battery_compartment();
}

// Top enclosure assembly + custom battery retainer clip
translate([0, 0, explode_top]) {
    color(top_shell_color)
        top_shell();
    color(pocket_color)
        keyboard_pocket_tray();
}

inner_right_x = enclosure_width / 2 - wall_thickness;
bay_center_x = inner_right_x - battery_width / 2;
translate([bay_center_x, battery_center_y, wall_thickness + battery_height + 1.5 + explode_top * 0.5])
    color(custom_part_color)
        battery_retainer_clip();
