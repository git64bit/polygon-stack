//////////////////////////////////////////////////////////////////////
// LibFile: workbench_wrapper_contract.scad
// Project: Polygon Stack
// FileGroup: Contract Test
// FileSummary: Verifies fallback values for both Laboratory generators.
//////////////////////////////////////////////////////////////////////

include <../config/defaults.scad>

assert(wb_workbench_name == "development");
assert(wb_project_name == "ROUNDED_POLYGON_LAB");
assert(wb_render_mode == "report_only");
assert(wb_report_level == "full");
assert(wb_lab_outside_width == 80);
assert(wb_lab_outside_depth == 60);
assert(wb_lab_corner_radius == 20);
assert(wb_lab_perimeter_clear_span == 8);
assert(wb_lab_wall_clear_span == 6);
assert(wb_lab_wall_span_count == 1);
assert(wb_lab_trace_width == 0.8);
assert(wb_lab_deposited_layer_height == 0.2);
assert(wb_lab_deposited_layer_count == 8);
assert(wb_lab_seam_face == "SOUTH");
assert(wb_lab_first_layer_pattern == "PERIMETER");
assert(wb_lab_polygon_side_count == 8);
assert(wb_lab_polygon_nominal_outside_size == 80);
assert(wb_lab_polygon_seam_face_index == 0);

echo("POLYGON STACK WORKBENCH WRAPPER CONTRACT: PASS");
