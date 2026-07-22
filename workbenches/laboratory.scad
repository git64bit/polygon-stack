//////////////////////////////////////////////////////////////////////
// LibFile: laboratory.scad
// Project: Polygon Stack
// FileGroup: Executable Workbench
// FileSummary: Mutable Laboratory entry point for rounded polygon wall presets.
//////////////////////////////////////////////////////////////////////

/* [Laboratory project] */
project_name_selected = "ROUNDED_POLYGON_LAB"; // [ROUNDED_POLYGON_LAB]

/* [Rounded rectangle] */
lab_outside_width = 80;
lab_outside_depth = 60;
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
lab_seam_face = "SOUTH"; // [SOUTH,EAST,NORTH,WEST]

/* [Render mode] */
render_mode = "structural_wall"; // [structural_wall,report_only]

/* [Console report] */
report_level = "full"; // [summary,full]

/* [Hidden] */
workbench_name = "laboratory";
include <../main.scad>
