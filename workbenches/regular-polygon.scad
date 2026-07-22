//////////////////////////////////////////////////////////////////////
// LibFile: regular-polygon.scad
// Project: Polygon Stack
// FileGroup: Executable Workbench
// FileSummary: Mutable Laboratory entry point for rounded regular polygons.
//////////////////////////////////////////////////////////////////////

/* [Regular polygon] */
lab_polygon_side_count = 8; // [4,5,6,7,8,9,10,11,12]
// Twice the outside apothem; literal across-flats size for even side counts.
lab_polygon_nominal_outside_size = 80;
lab_corner_radius = 12;

/* [Grid spans] */
lab_perimeter_clear_span = 8;
lab_wall_clear_span = 6;
lab_wall_span_count = 1;
lab_trace_width = 0.8;

/* [Layer stack] */
lab_deposited_layer_height = 0.2;
lab_deposited_layer_count = 8;
lab_first_layer_pattern = "PERIMETER"; // [PERIMETER,CROSS_WALL]

/* [Seam] */
lab_polygon_seam_face_index = 0;

/* [Render mode] */
render_mode = "structural_wall"; // [structural_wall,report_only]

/* [Console report] */
report_level = "full"; // [summary,full]

/* [Hidden] */
project_name_selected = "ROUNDED_REGULAR_POLYGON_LAB";
workbench_name = "laboratory";
include <../main.scad>
