// C-melody saxophone mouthpiece (draft): the alto and tenor presets blended by pitch
// (C sits 3/5 of the way from Eb down to Bb); shank and reed seat fitted to a 1920s horn.
// Geometry: lib/mouthpiece_base.scad.

include <../lib/mouthpiece_base.scad>  // geometry + defaults; everything below overrides it (keep this line first)

/* [Shank] */
// Inside diameter of the shank, where the neck cork goes (mm): smaller = tighter.
shank_hole = 16.1; // [10:0.05:27]
// How much wider the socket's mouth is, per side (mm), to ease it onto the cork.
shank_bevel = 1.0; // [0:0.1:3]
// How far in the socket's lead-in goes (mm).
shank_bevel_depth = 1.0; // [0.2:0.1:20]
// How far the cork goes in (mm). Other settings give way to keep it.
shank_depth = 24.5; // [10:0.5:70]
// Diameter of the tube behind the socket (mm), about your neck tip's inside diameter.
bore_diameter = 16.1; // [8:0.1:24]
// Angle between the neck's line and the reed table (degrees); about 4 is typical.
bore_tilt = 4.2; // [-3:0.1:8]
// Outside diameter of the shank at the neck end (mm); grows if the wall gets too thin.
shank_diameter = 22.6; // [14:0.1:32]

/* [Chamber] */
// Cross-section of the chamber after the throat.
chamber_shape = "round"; // [round, square, horseshoe]
// Width of the chamber after the throat (mm), whatever the throat's width.
chamber_width = 15.4; // [4:0.1:36]
// How gradually the chamber widens after the throat: low = quickly, high = slowly.
chamber_flare = 0.4; // [0.1:0.05:0.9]
// Length of the full-width run (mm); 40 = Auto: it ends short of the tip.
chamber_full_length = 40; // [0:0.5:40]
// Target chamber height before the window (mm); 0 = Auto (no extra height).
chamber_height = 0; // [0:0.1:30]
// Floor from throat to window: - drops early (deeper), + stays high (a ramp).
floor_shape = 0; // [-1:0.05:1]
// Where the bore opens into the chamber (the throat), from the neck end (mm).
throat_position = 49; // [20:0.5:90]
// Width of the throat, where the bore opens into the chamber (mm).
throat_width = 14.6; // [5:0.1:24]
// Length of the bore's narrowing into the throat (mm). Short = an abrupt step.
throat_taper = 10; // [1:0.5:80]
// Throat cross-section; "chamber" = the same as the chamber.
throat_shape = "chamber"; // [chamber, round, square, horseshoe]

/* [Baffle] */
// The roof's shape over the reed (see the picture); Original = the preset's own.
baffle_type = "measured"; // [measured, flat, rollover, step, concave]
// Baffle height change (mm): + toward the reed, - away; 0 = as the preset.
baffle_height = 0; // [-3:0.1:4]
// Baffle length change (mm): + longer toward the shank, - shorter; tip end stays.
baffle_length = 0; // [-40:0.5:15]
// Bends the baffle: - comes down early, + stays up and drops late.
baffle_curve = 0; // [-1:0.05:1]
// How big and abrupt the step is; 0 = a plain slope (Step baffle only).
step_size = 1; // [0:0.05:1]
// Height of a smooth hump on the baffle just behind the tip (mm).
baffle_hump = 0; // [0:0.1:3]
// A texture on the baffle: grooves along it, grooves across it, or dimples.
baffle_texture = "none"; // [none, along, across, dimples]
// Texture cut into the baffle (engraved) or standing out of it (raised).
baffle_texture_style = "engraved"; // [engraved, raised]
// Width of each groove or dimple (mm); kept under the spacing, the depth giving way.
baffle_texture_thickness = 2; // [0.3:0.05:4]
// How deep the texture cuts, or how far it stands out (mm); less where there is no room.
baffle_texture_depth = 0.4; // [0.1:0.05:1]
// Distance between the grooves or dimples (mm).
baffle_texture_spacing = 3; // [1:0.1:8]
// How far across the baffle the texture reaches, as a share of its width (1 = wall to wall).
baffle_texture_extent = 1; // [0.2:0.05:1]
// How grooves across bend, when they do: a smooth curve or a V.
baffle_texture_shape = "curved"; // [curved, v]
// How much grooves across bend: - the middle trails toward the shank, + it leads toward the tip.
baffle_texture_bend = 0; // [-1:0.05:1]
// How the bend changes toward the tip end (added there, eased in along the baffle).
baffle_texture_bend_change = 0; // [-2:0.05:2]

/* [Window] */
// Length of the opening under the reed (mm).
window_length = 41; // [8:0.5:70]
// Rounding of the window's back corners (mm).
window_rear_radius = 5.4; // [0:0.1:10]
// Chamber side walls (degrees): + lean out toward the roof, - lean in (a trapezoid).
sidewall_angle = 0; // [-20:1:30]
// Width of the side rails the reed seals on (mm); the window fills the rest.
side_rail_width = 1.85; // [0.8:0.05:2.5]
// How much wider the side rails get toward the back of the window (mm); 0 = even.
side_rail_widening = -0.45; // [-1:0.05:2]
// Thickness of the tip rail (mm).
tip_rail_thickness = 0.9; // [0.3:0.02:3]
// Slope the inside of the tip at 45 degrees so it prints without sagging.
tip_bevel = false;
// How round the tip is, seen from above: how far back its curve reaches (mm).
tip_curve = 3.7; // [0.5:0.1:12]

/* [Table] */
// Width of the reed seat at the tip (mm). Match your reed.
table_width_tip = 16.0; // [8:0.1:30]
// Width of the reed seat at the back (mm). Match your reed's heel.
table_width_rear = 13.6; // [8:0.1:30]
// From the tip to the table's back end (mm), facing included; longer than the reed is normal.
table_length = 75.5; // [50:0.5:120]
// A slight hollow along the reed seat (mm) so the reed seals at both ends.
table_concavity = 0; // [0:0.005:0.3]

/* [Facing] */
// Gap at the tip, from the tip rail to a straightedge on the table (mm).
tip_opening = 2.21; // [0.5:0.01:4.5]
// From the tip back to the break, where the rails leave the flat table (mm).
facing_length = 24.6; // [10:0.1:45]
// How the facing curves (the chart's buttons set it too): Power curve, Radius or Gauge points.
facing_model = "power"; // [power, arc, gauge]
// Power facing only: 2 opens evenly; lower opens sooner, higher later.
facing_exponent = 1.8; // [1.5:0.05:3]

/* [Exterior] */
// Total length, neck end to tip (mm). Also changes the inside volume.
overall_length = 93.7; // [55:0.1:160]
// Widest outside width of the body, side to side (mm).
body_width = 30; // [18:0.1:40]
// Height of the body's top above the reed table, at its tallest (mm).
body_height = 28.6; // [18:0.1:40]
// Height of the beak above the table plane at the tip (mm).
beak_tip_height = 3.6; // [2:0.1:8]
// Body cross-section: 2 = round, higher = boxier, lower = pointed sides.
body_squareness = 2.0; // [1.2:0.1:8]
// The beak's top, seen from the tip: ridged (a peak along it) or flat.
beak_squareness = 1.5; // [1.2:0.1:8]
// The beak's line from the side: full (bulging) or scooped (hollowed).
beak_curve = 0; // [-1:0.05:1]
// Beak length change (mm): + longer (shoulder toward the shank), - shorter.
beak_length = 0; // [-15:0.5:15]
// 0 = a crisp step (as designed), 1 = a smooth, gradual drop into the beak.
shoulder_smoothness = 0; // [0:0.05:1]
// How wide the beak's top is: - narrower, rounder top; + wider, fuller top. 0 = as designed.
beak_top_width = 0; // [-1:0.05:1]
// How far the shoulder line runs down the sides toward the tip (mm); 0 = straight across.
shoulder_sweep = 0; // [0:0.5:20]
// The lower sides near the tip, seen from the tip: tucked in (curved) or straight down.
underside_squareness = 1.2; // [1.2:0.1:8]

/* [Lettering] */
// Text on top (empty = none), several lines OK; {tip} puts in the tip size.
top_text = "";
// Letter height (mm).
top_text_size = 5; // [2:0.5:20]
// Which way the text reads: along the mouthpiece or across it (flipped = upside down).
top_text_angle = 90; // [0:90:270]
// Moves the top text toward the tip (+) or the shank (-) (mm).
top_text_position = 0; // [-50:0.5:50]
// A picture (SVG file) on top; solid shapes work, thin line drawings don't.
top_image = "";
// Picture width (mm).
top_image_width = 14; // [4:0.5:90]
// Picture height / width, for spacing (the app fills it in).
top_image_aspect = 1; // [0.1:0.01:10]
// Picture rotation (degrees).
top_image_angle = 0; // [0:15:345]
// Moves the picture toward the tip (+) or the shank (-) (mm).
top_image_position = 0; // [-50:0.5:50]
// Wrap the picture around the body like a label.
top_image_wrap = false;
// Text on the right side (seen from above, tip away). Lines, variables as on top.
side_text_right = "";
// Text on the left side.
side_text_left = "";
// Side letter height (mm).
side_text_size = 3.5; // [1.5:0.5:10]
// Side text from just behind the ligature: + toward the tip, - toward the shank (mm).
side_text_position = 0; // [-50:0.5:50]
// Moves the side text up (+) or down (-) (mm).
side_text_vertical = 0; // [-10:0.5:10]
// Ligature and cap lettering; the mouthpiece's is always engraved (the ligature slides over it).
lettering_style = "engraved"; // [engraved, raised]
// How deep the letters go, or how far they stand out (mm).
lettering_depth = 0.5; // [0.2:0.05:1.5]
// Typeface. Keep script and blackletter faces 5mm or taller.
lettering_font = "Sans Bold"; // [Sans Bold, Sans, Serif Bold, Serif, Serif Italic, Mono Bold, Courier Prime, Bebas Neue, Anton, Marcellus SC, Rozha One, Alfa Slab One, Limelight, Audiowide, Black Ops One, Unifraktur Cook, Lobster, Pacifico, Kaushan Script]
// Keeps lettering this far back from the tip (mm).
lettering_tip_clearance = 22; // [5:0.5:60]
// The top text's own typeface; same = the Font at the top of Personalize.
top_text_font = "same"; // [same, Sans Bold, Sans, Serif Bold, Serif, Serif Italic, Mono Bold, Courier Prime, Bebas Neue, Anton, Marcellus SC, Rozha One, Alfa Slab One, Limelight, Audiowide, Black Ops One, Unifraktur Cook, Lobster, Pacifico, Kaushan Script]
// The side texts' own typeface; same = the Font at the top of Personalize.
side_text_font = "same"; // [same, Sans Bold, Sans, Serif Bold, Serif, Serif Italic, Mono Bold, Courier Prime, Bebas Neue, Anton, Marcellus SC, Rozha One, Alfa Slab One, Limelight, Audiowide, Black Ops One, Unifraktur Cook, Lobster, Pacifico, Kaushan Script]
// Text around the shank's round band at the neck end (empty = none); variables as on top.
shank_text = "";
// Shank letter height (mm); the band is short, so keep it small.
shank_text_size = 3; // [1.5:0.5:8]
// Where around the shank the text is centred (degrees): 0 = top, 90 = right, -90 = left.
shank_text_around = 0; // [-180:15:180]
// The shank text's own typeface; same = the Font at the top of Personalize.
shank_text_font = "same"; // [same, Sans Bold, Sans, Serif Bold, Serif, Serif Italic, Mono Bold, Courier Prime, Bebas Neue, Anton, Marcellus SC, Rozha One, Alfa Slab One, Limelight, Audiowide, Black Ops One, Unifraktur Cook, Lobster, Pacifico, Kaushan Script]
// Decoration on the shank's band: rounded rings, V flutes along it, a spiral or knurling.
shank_detail = "none"; // [none, rings, flutes, spiral, knurled]
// Shank decoration cut in (engraved) or standing out (raised).
shank_detail_style = "engraved"; // [engraved, raised]
// How many rings (as many as fit), flutes, spiral starts (up to 4) or knurl lines each way.
shank_detail_count = 3; // [1:1:40]
// Where a single ring sits: 0 = by the neck end, 1 = by the flare.
shank_detail_position = 0.25; // [0:0.05:1]
// How deep the rings or flutes go, or how far they stand out (mm); 1.2mm of wall stays.
shank_detail_depth = 0.6; // [0.3:0.05:1.2]
// How far up the shank decoration and text reach (mm); 0 = to the flare.
shank_detail_length = 0; // [0:1:30]

/* [Profile overrides] */
// Only with your own top outline: bore height at the neck end (mm).
bore_axis_height = 14.5; // [4:0.1:30]
// Advanced: outside width along the length, [[distance, width], ...]; [] = built-in.
ext_width_points = [];
// Advanced: top outline along the length, [[distance, height], ...].
ext_top_points = [];
// Advanced: underside behind the table, [[distance, height], ...].
ext_bottom_points = [];
// Advanced: height of each section's widest point, [[distance, height], ...].
ext_widest_points = [];
// Advanced: squareness of the upper outside, [[distance, squareness], ...].
ext_top_squareness_points = [];
// Advanced: squareness of the lower outside, [[distance, squareness], ...].
ext_bottom_squareness_points = [];
// Advanced: reed seat width along the length, [[distance, width], ...].
table_width_points = [];
// Advanced: inside width along the length, [[distance, width], ...].
interior_width_points = [];
// Advanced: squareness of the upper inside, [[distance, squareness], ...].
interior_top_squareness_points = [];
// Advanced: squareness of the lower inside, [[distance, squareness], ...].
interior_bottom_squareness_points = [];
// Advanced: floor to the window (can start before the throat), [[distance, height], ...].
floor_points = [];
// Advanced: your own baffle, [[distance, height above the table], ...]; wins over the shape.
baffle_points_custom = [];
// Advanced: your own facing (Gauge), [[mm from the tip, gap], ...].
facing_gauge_points = [];
// Shape edits (the app's "Edit shape"): mm added to the outline after the sliders, so the sliders
// keep working, [[fraction of the length, mm], ...]; 0 at both ends unless given there.
// Shape edit: mm added to the top outline at that fraction of the length (+ = higher).
top_adjust = [];
// Shape edit: mm added to the underside height (+ = underside moves up).
underside_adjust = [];
// Shape edit: mm added to the full outside width (not per side).
width_adjust = [];
// Shape edit: mm added to the baffle's height above the table (+ = roof away from the reed).
baffle_adjust = [];
// Shape edit: mm added to the floor height (+ = floor higher).
floor_adjust = [];
// Shape edit: mm added to the chamber's full width (not per side).
chamber_width_adjust = [];

/* [Manufacturing] */
// Thinnest wall allowed (mm). The inside shrinks to keep it.
min_wall = 2.0; // [1.2:0.1:4]
// Extra on the table and facing to sand flat after printing (mm); try 0.1-0.2.
print_stock = 0; // [0:0.01:0.5]

/* [Ligature] */
// A ligature is made for this design (the app shows it and offers its download).
ligature_made = false;
// Length of the ligature band along the mouthpiece (mm), on its short side.
ligature_length = 12; // [6:0.5:30]
// Band's front edge (mm): 0 = just behind the window, minus = over the window.
ligature_position = 2; // [-10:0.5:40]
// Band thickness (mm): thinner flexes onto it more easily, thicker grips harder.
ligature_wall = 2.0; // [1.2:0.1:5]
// D hugs the reed flat underneath; Round is a plain ring; Follows takes the body's shape.
ligature_shape = "d"; // [d, round, conform]
// A tail on one side, running toward the shank (mm); 0 = a straight band.
ligature_tongue = 7; // [0:0.5:15]
// Which side the tail runs along: the top, or under the reed.
ligature_tongue_side = "top"; // [top, reed]
// Gap between the band and the mouthpiece's body (mm); the reed is squeezed instead.
ligature_fit = 0.1; // [-0.4:0.05:0.5]
// How hard the band presses the reed onto the table (mm): bigger = tighter.
ligature_reed_grip = 0.2; // [0:0.05:0.6]
// How the ligature holds the reed: pressed on by the band alone, or by a thumbscrew under the reed.
ligature_closure = "friction"; // [friction, screw]
// Where the screw's plate presses on the reed: all over, the middle, the edges or two bars across.
ligature_plate = "full"; // [full, centre, edges, bars]
// Plate width (% of the reed's width, less a margin): narrower presses less of the reed.
ligature_plate_width = 100; // [30:5:100]
// Plate length along the reed (mm): it can reach up to 4mm past each end of the band.
ligature_plate_length = 100; // [4:0.5:40]
// Room under the reed for the plate to back off (mm): bigger = looser (and a deeper band).
ligature_reed_room = 2; // [0.5:0.1:4]
// The screw: printed with the ligature, or a metal one in a nut or a heat-set insert in the boss.
ligature_screw = "printed"; // [printed, nut, insert]
// Size of the metal screw.
ligature_screw_size = "M3"; // [M3, M4, M5]
// Metal screw: extra room in the nut pocket or insert hole (mm); + = looser.
ligature_hardware_fit = 0; // [-0.3:0.05:0.3]
// Text on the ligature's top (empty = none). Lines, variables as on the top text.
ligature_text = "";
// The ligature text's own typeface; same = the Font at the top of Personalize.
ligature_text_font = "same"; // [same, Sans Bold, Sans, Serif Bold, Serif, Serif Italic, Mono Bold, Courier Prime, Bebas Neue, Anton, Marcellus SC, Rozha One, Alfa Slab One, Limelight, Audiowide, Black Ops One, Unifraktur Cook, Lobster, Pacifico, Kaushan Script]
// Ligature letter height (mm).
ligature_text_size = 4; // [2:0.5:12]
// Which way the ligature's text reads: along or across (flipped = upside down).
ligature_text_angle = 90; // [0:90:270]
// A picture (SVG file) on the ligature; same = the mouthpiece's top picture; empty = none.
ligature_image = "same";
// Ligature picture width (mm).
ligature_image_width = 8; // [3:0.5:30]
// Picture height / width, for spacing (the app fills it in).
ligature_image_aspect = 1; // [0.1:0.01:10]
// Ligature picture rotation (degrees).
ligature_image_angle = 0; // [0:15:345]
// Moves the ligature's text and picture toward the tip (+) or the shank (-) (mm).
ligature_lettering_position = 0; // [-15:0.5:15]

/* [Cap] */
// A cap is made for this design (the app shows it and offers its download).
cap_made = false;
// What the cap goes over: the ligature made for this design, or a metal one.
cap_ligature = "printed"; // [printed, metal]
// How hard the rim squeezes the ligature (mm): bigger = tighter; 0 = no squeeze.
cap_grip = 0.15; // [0:0.05:0.5]
// Side of the slot up from the rim, and of a metal ligature's screws: under the reed or on top.
cap_slot_side = "reed"; // [reed, top]
// Slot up from the rim, for air and so the rim clips on: length (mm); 0 = none.
cap_slot_length = 30; // [0:1:80]
// Slot width (mm).
cap_slot_width = 3; // [1:0.5:8]
// Air holes through the closed end, in a row (0 = none).
cap_end_vents = 3; // [0:1:7]
// End hole diameter (mm).
cap_end_vent_size = 2; // [1:0.5:4]
// Air vents on both sides, between the rim and the tip: slots along the cap, round holes, or none.
cap_side_vents = "none"; // [none, slots, holes]
// How many vents on each side (slots stack up the side, holes run along it).
cap_side_vent_count = 2; // [1:1:5]
// Vent width, or a hole's diameter (mm).
cap_side_vent_size = 2.5; // [1.5:0.5:5]
// Space between neighbouring vents (mm).
cap_side_vent_gap = 3; // [1:0.5:10]
// Wall thickness (mm).
cap_wall = 1.6; // [1.2:0.1:4]
// Follows the mouthpiece (smoothed), or round.
cap_shape = "conform"; // [conform, round]
// Lengthens the cap toward the shank (mm); the most covers the whole mouthpiece.
cap_extend = 0; // [0:1:120]
// Space between the tip and the inside of the closed end (mm).
cap_end_gap = 4; // [1:0.5:20]
// Closed end's shape: 0.6 = a low dome, 1 = a full dome as tall as the end gap (lower needs supports).
cap_end_dome = 1; // [0.6:0.1:1]
// A raised bead around the open end (mm out from the wall); 0 = none.
cap_rim_bead = 0.6; // [0:0.1:1.5]
// Text on the cap's top (empty = none). Lines, variables as on the top text.
cap_text = "";
// The cap text's own typeface; same = the Font at the top of Personalize.
cap_text_font = "same"; // [same, Sans Bold, Sans, Serif Bold, Serif, Serif Italic, Mono Bold, Courier Prime, Bebas Neue, Anton, Marcellus SC, Rozha One, Alfa Slab One, Limelight, Audiowide, Black Ops One, Unifraktur Cook, Lobster, Pacifico, Kaushan Script]
// Cap letter height (mm).
cap_text_size = 5; // [2:0.5:14]
// Which way the cap's text reads: along or across (flipped = upside down).
cap_text_angle = 0; // [0:90:270]
// A picture (SVG file) on the cap; same = the mouthpiece's top picture; empty = none.
cap_image = "same";
// Cap picture width (mm).
cap_image_width = 10; // [3:0.5:40]
// Picture height / width, for spacing (the app fills it in).
cap_image_aspect = 1; // [0.1:0.01:10]
// Cap picture rotation (degrees).
cap_image_angle = 0; // [0:15:345]
// Moves the cap's text and picture toward the tip (+) or the shank (-) (mm).
cap_lettering_position = 0; // [-30:0.5:30]
// Metal ligature: band length along the mouthpiece (mm).
cap_metal_length = 16; // [6:0.5:30]
// Metal ligature: front edge, mm behind the window's back end.
cap_metal_position = 2; // [-10:0.5:25]
// Metal ligature: how far the band stands out of the body all round (mm).
cap_metal_proud = 1.2; // [0:0.1:4]
// Metal ligature: width of its screws and their posts, across (mm); the slot widens to clear it.
cap_metal_screw_width = 14; // [4:0.5:30]
// Metal ligature: length of the screw block along the mouthpiece (mm).
cap_metal_screw_length = 12; // [4:0.5:30]

/* [Output] */
// What to make: the mouthpiece, a shank test ring, a ligature, a cap, or debug pieces.
part = "mouthpiece"; // [mouthpiece, shank_test_ring, ligature, ligature_band, ligature_plate, ligature_screw, cap, ligature_seated, cap_seated, reed_model, ligature_clash, cap_clash, metal_ligature_model, air_model, interior_only, debug_exterior, debug_interior, debug_window_cutter, debug_window_only, debug_window_planform, debug_facing_cutter, debug_facing_only, debug_ext_minus_interior, debug_ext_minus_window, debug_ext_minus_facing, clearance_report, facing_report]
// Overrides the Quality menu once changed: higher is smoother but slower; 64 prints fine.
render_fn = 64; // [16:8:128]
// Stand it on its neck end, as printed. Off: lie it on the reed table.
print_orientation = true;

/* [Hidden] */

// The design's name and its voice, for the lettering variables {title}, {voice} and
// {voice_letter} (the app fills design_title in from the design's name).
design_title = "";
voice = "C-melody";

// Built-in outline, [[fraction of L, value], ...] joined by PCHIP (rounded, hand-smoothed caliper-
// style stations measured from a real mouthpiece; the base file's are the alto's): full width,
// top, underside behind the table (the table cut takes over after it), height of the section's
// widest point, top and underside squareness, and the "medium" baffle. Shape: short tenon, quick
// flare to the widest body, near-flat top, a steep shoulder at ~60% of the length (where the
// section gets boxier), then a straight beak to a thin, WIDE tip. Any ext_*_points override
// replaces the matching curve.
shape_width = [[0, 22.59], [0.078, 22.59], [0.085, 22.62], [0.098, 22.71], [0.105, 22.88], [0.119, 23.39], [0.125, 23.75], [0.139, 24.8], [0.145, 25.36], [0.159, 26.8], [0.165, 27.39], [0.18, 28.85], [0.185, 29.19], [0.2, 29.91], [0.248, 29.59], [0.29, 29.18], [0.46, 27.59], [0.62, 26.02], [0.745, 24.74], [0.83, 23.45], [0.838, 23.26], [0.9, 21.15], [0.962, 18.46], [1, 16.6]];
shape_top = [[0, 26.1], [0.093, 25.74], [0.108, 25.77], [0.124, 25.97], [0.138, 26.33], [0.152, 26.91], [0.165, 27.56], [0.17, 27.83], [0.178, 28.11], [0.186, 28.38], [0.192, 28.45], [0.205, 28.48], [0.23, 28.17], [0.3, 27.27], [0.32, 27.04], [0.405, 26.06], [0.46, 25.42], [0.495, 25.01], [0.54, 24.44], [0.575, 24.03], [0.58, 23.97], [0.585, 23.49], [0.595, 22.09], [0.6, 21.49], [0.61, 20.38], [0.62, 19.56], [0.645, 18], [0.672, 16.69], [0.685, 16.09], [0.775, 12.49], [1, 3.6]];
shape_bottom = [[0, 3.47], [0.092, 2.73], [0.117, 2.35], [0.139, 1.84], [0.169, 0.91], [0.198, 0]];
shape_widest = [[0, 14.86], [0.169, 14.68], [0.181, 14.63], [0.196, 14.36], [0.209, 13.99], [0.222, 13.62], [0.236, 13.35], [0.249, 13.24], [0.272, 13.04], [0.37, 12.33], [0.388, 12.18], [0.617, 10.63], [0.697, 9.96], [0.766, 9.11], [0.771, 9.02], [0.806, 8.11], [0.846, 6.8], [0.865, 6.2], [0.887, 5.49], [0.908, 4.79], [0.927, 4.19], [0.951, 3.44], [0.957, 3.25]];
shape_top_squareness = [[0, 2], [0.1, 2.06], [0.56, 1.94], [0.58, 2], [0.62, 2.3], [0.64, 2.34], [0.68, 2.18], [0.81, 1.6], [0.84, 1.54], [1, 1.54]];
shape_bottom_squareness = [[0, 2], [0.2, 2], [0.38, 1.88], [0.68, 1.75], [0.74, 1.66], [0.745, 1.64], [0.815, 1.33], [0.87, 1.2], [1, 1.2]];
shape_baffle = [[0.446, 19.66], [0.485, 18.57], [0.519, 17.55], [0.579, 15.66], [0.613, 14.38], [0.71, 10.43], [0.715, 10.24], [0.773, 8.1], [0.783, 7.76], [0.857, 5.49], [0.915, 3.7], [0.925, 3.49], [0.974, 2.58]];
// Commercial tip-opening range for this instrument — only used for a validate() warning (mm).
tip_opening_range = [1.52, 3.36];
// Smallest baffle-to-reed gap near the throat (mm); only warns.
min_airgap = 0.5;
